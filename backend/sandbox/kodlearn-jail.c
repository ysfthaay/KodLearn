// kodlearn-jail: runs gcc or a learner's program locked down (Linux only).
// Installed setuid root in the Docker image (see backend/Dockerfile);
// called by backend/src/services/sandbox.js:
//
//   kodlearn-jail compile|run /tmp/kodlearn-runs/run-XXXXXX -- command args...
//
// The launcher forks. The child:
//   - starts its own process group,
//   - sets limits (memory, processes, CPU time, file size, open files, no core files),
//   - becomes the unprivileged `kodlearn-run` user, which can't read the
//     server's secrets (firebase-key.json, /proc/<server>/environ are
//     owned by the server's user with mode 600/400),
//   - turns on no_new_privs and a seccomp filter: no sockets (so no
//     network, including the cloud metadata server), no io_uring, ptrace,
//     bpf, namespaces or mounts; a run can't leave its process group,
//   - execs the command in the run folder.
// The parent stays, waits, and when the child ends (or the server stops the
// run with SIGTERM) it kills the whole process group, so nothing a program
// forked outlives the run. It exits with the child's status.

#define _GNU_SOURCE
#include <errno.h>
#include <grp.h>
#include <linux/audit.h>
#include <linux/filter.h>
#include <linux/seccomp.h>
#include <pwd.h>
#include <signal.h>
#include <stddef.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/prctl.h>
#include <sys/resource.h>
#include <sys/stat.h>
#include <sys/syscall.h>
#include <sys/types.h>
#include <sys/wait.h>
#include <unistd.h>

#define RUNNER_USER "kodlearn-run"
#define WORK_ROOT "/tmp/kodlearn-runs/"

#if defined(__x86_64__)
#define ARCH AUDIT_ARCH_X86_64
#elif defined(__aarch64__)
#define ARCH AUDIT_ARCH_AARCH64
#else
#error "unsupported architecture"
#endif

static pid_t child = 0;

static void die(const char *what) {
  fprintf(stderr, "kodlearn-jail: %s: %s\n", what, strerror(errno));
  _exit(126);
}

static void limit(int resource, rlim_t value) {
  struct rlimit r = {value, value};
  if (setrlimit(resource, &r) != 0) die("setrlimit");
}

#define DENY(nr) BPF_JUMP(BPF_JMP | BPF_JEQ | BPF_K, (nr), 0, 1), BPF_STMT(BPF_RET | BPF_K, SECCOMP_RET_ERRNO | EACCES)

static void lock_syscalls(int run) {
  struct sock_filter common[] = {
      BPF_STMT(BPF_LD | BPF_W | BPF_ABS, offsetof(struct seccomp_data, arch)),
      BPF_JUMP(BPF_JMP | BPF_JEQ | BPF_K, ARCH, 1, 0),
      BPF_STMT(BPF_RET | BPF_K, SECCOMP_RET_KILL_PROCESS),
      BPF_STMT(BPF_LD | BPF_W | BPF_ABS, offsetof(struct seccomp_data, nr)),
#if defined(__x86_64__)
      // x32 system calls would slip past the numbers below.
      BPF_JUMP(BPF_JMP | BPF_JGE | BPF_K, 0x40000000, 0, 1),
      BPF_STMT(BPF_RET | BPF_K, SECCOMP_RET_KILL_PROCESS),
#endif
      DENY(__NR_socket),
      DENY(__NR_socketpair),
      DENY(__NR_io_uring_setup),
      DENY(__NR_ptrace),
      DENY(__NR_bpf),
      DENY(__NR_userfaultfd),
      DENY(__NR_unshare),
      DENY(__NR_setns),
      DENY(__NR_mount),
      DENY(__NR_keyctl),
      DENY(__NR_add_key),
      DENY(__NR_request_key),
      DENY(__NR_perf_event_open),
  };
  // A run must stay in the process group the parent kills at the end.
  struct sock_filter run_only[] = {
      DENY(__NR_setsid),
      DENY(__NR_setpgid),
  };
  struct sock_filter allow[] = {BPF_STMT(BPF_RET | BPF_K, SECCOMP_RET_ALLOW)};

  size_t n = sizeof common / sizeof *common + (run ? sizeof run_only / sizeof *run_only : 0) + 1;
  struct sock_filter *filter = calloc(n, sizeof *filter);
  if (!filter) die("calloc");
  size_t i = 0;
  memcpy(filter + i, common, sizeof common);
  i += sizeof common / sizeof *common;
  if (run) {
    memcpy(filter + i, run_only, sizeof run_only);
    i += sizeof run_only / sizeof *run_only;
  }
  filter[i] = allow[0];

  struct sock_fprog prog = {.len = (unsigned short)n, .filter = filter};
  if (prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0) != 0) die("no_new_privs");
  if (prctl(PR_SET_SECCOMP, SECCOMP_MODE_FILTER, &prog) != 0) die("seccomp");
}

static void stop_all(int sig) {
  (void)sig;
  if (child > 0) kill(-child, SIGKILL);
}

int main(int argc, char **argv) {
  if (argc < 5 || strcmp(argv[3], "--") != 0) {
    fprintf(stderr, "usage: kodlearn-jail compile|run <dir> -- command [args...]\n");
    return 125;
  }
  int run = strcmp(argv[1], "run") == 0;
  if (!run && strcmp(argv[1], "compile") != 0) {
    fprintf(stderr, "kodlearn-jail: kind must be compile or run\n");
    return 125;
  }
  // Only a direct child of WORK_ROOT, made by the server.
  const char *dir = argv[2];
  size_t root_len = strlen(WORK_ROOT);
  if (strncmp(dir, WORK_ROOT, root_len) != 0 || strchr(dir + root_len, '/') || strstr(dir, "..") || !dir[root_len]) {
    fprintf(stderr, "kodlearn-jail: bad run folder\n");
    return 125;
  }
  struct passwd *pw = getpwnam(RUNNER_USER);
  if (!pw) die("no " RUNNER_USER " user");

  signal(SIGTERM, stop_all);
  signal(SIGINT, stop_all);
  signal(SIGHUP, stop_all);
  // Processes the program forks are re-parented here when their parent
  // dies, so they're collected below instead of lingering as zombies,
  // which would still count against the runner user's process limit.
  if (prctl(PR_SET_CHILD_SUBREAPER, 1, 0, 0, 0) != 0) die("subreaper");

  child = fork();
  if (child < 0) die("fork");
  if (child == 0) {
    signal(SIGTERM, SIG_DFL);
    signal(SIGINT, SIG_DFL);
    signal(SIGHUP, SIG_DFL);
    if (setpgid(0, 0) != 0) die("setpgid");
    if (chdir(dir) != 0) die("chdir");

    // Per-process limits; RLIMIT_NPROC counts every process of the runner
    // user, so it also caps all runs together.
    limit(RLIMIT_CORE, 0);
    limit(RLIMIT_NOFILE, run ? 64 : 256);
    limit(RLIMIT_AS, run ? (rlim_t)256 << 20 : (rlim_t)1 << 30);
    limit(RLIMIT_CPU, run ? 10 : 20);
    limit(RLIMIT_FSIZE, run ? (rlim_t)8 << 20 : (rlim_t)64 << 20);
    limit(RLIMIT_NPROC, 128);

    if (setgroups(0, NULL) != 0) die("setgroups");
    if (setgid(pw->pw_gid) != 0) die("setgid");
    if (setuid(pw->pw_uid) != 0) die("setuid");
    if (setuid(0) == 0) {
      fprintf(stderr, "kodlearn-jail: could not drop root\n");
      _exit(126);
    }
    // Everything a run creates stays removable by the server, which
    // deletes the run folder afterwards (the folder itself is private).
    umask(0);
    lock_syscalls(run);
    execvp(argv[4], argv + 4);
    die("exec");
  }

  int status = 0;
  while (waitpid(child, &status, 0) < 0) {
    if (errno != EINTR) die("waitpid");
  }
  // Whatever the program forked goes with it, and is collected.
  kill(-child, SIGKILL);
  while (waitpid(-1, NULL, 0) > 0 || errno == EINTR) {
  }
  if (WIFEXITED(status)) return WEXITSTATUS(status);
  if (WIFSIGNALED(status)) return 128 + WTERMSIG(status);
  return 1;
}
