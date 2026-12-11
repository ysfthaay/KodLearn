# KodLearn backend with the code sandbox (docs/next-steps-plan.md, Phase 0).
# Build from the repository root (the tests read content/):
#   docker build -f backend/Dockerfile -t kodlearn-backend .
#   docker run --rm kodlearn-backend npm test          # all tests, sandbox included
#   docker run -p 3000:3000 -e GEMINI_API_KEY=... \
#     -e FIREBASE_SERVICE_ACCOUNT="$(cat backend/firebase-key.json)" kodlearn-backend
# Secrets come in as environment variables: the server's environment is
# private to its own user, which learner programs never run as.
FROM node:22-bookworm-slim

RUN apt-get update \
 && apt-get install -y --no-install-recommends gcc libc6-dev tini \
 && rm -rf /var/lib/apt/lists/*

# Two users: the server, and the one learner code runs as.
RUN useradd --system --create-home --shell /usr/sbin/nologin kodlearn \
 && useradd --system --no-create-home --shell /usr/sbin/nologin kodlearn-run

# The launcher: setuid root, runnable only by the server's group.
COPY backend/sandbox/kodlearn-jail.c /tmp/kodlearn-jail.c
RUN gcc -O2 -Wall -Wextra -Werror -o /usr/local/bin/kodlearn-jail /tmp/kodlearn-jail.c \
 && rm /tmp/kodlearn-jail.c \
 && chown root:kodlearn /usr/local/bin/kodlearn-jail \
 && chmod 4750 /usr/local/bin/kodlearn-jail

WORKDIR /app
COPY backend/package.json backend/package-lock.json ./
RUN npm ci --omit=dev
COPY backend/src ./src
COPY backend/test ./test
COPY content /content

ENV NODE_ENV=production \
    KODLEARN_SANDBOX=jail \
    PORT=3000
USER kodlearn
EXPOSE 3000
# tini reaps orphaned processes, as PID 1 should.
ENTRYPOINT ["/usr/bin/tini", "--"]
CMD ["node", "src/server.js"]
