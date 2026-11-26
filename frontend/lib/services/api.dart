import 'package:firebase_auth/firebase_auth.dart';

/// Backend base URL. Override at build time for deployment:
///   flutter run -d chrome --dart-define=API_BASE=https://api.example.com
const String kApiBase = String.fromEnvironment(
  'API_BASE',
  defaultValue: 'http://localhost:3000',
);

/// WebSocket URL for interactive runs (same host, ws/wss scheme).
Uri get kRunSocketUri => Uri.parse(kApiBase.replaceFirst(RegExp(r'^http'), 'ws'));

/// `/api/code/<path>` on the backend, e.g. `apiUri('/run')`.
Uri apiUri(String path) => Uri.parse('$kApiBase/api/code$path');

/// Headers for backend calls: JSON content type plus the signed-in user's
/// Firebase ID token, which the backend verifies to know who is calling.
Future<Map<String, String>> authHeaders() async {
  final token = await FirebaseAuth.instance.currentUser?.getIdToken();
  return {
    'Content-Type': 'application/json',
    if (token != null) 'Authorization': 'Bearer $token',
  };
}
