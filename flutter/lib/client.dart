import 'package:client/echo_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

// Override at build/run time:
// flutter run -d chrome --dart-define=SERVER_URL=https://your-backend.example/
//
// Otherwise the URL comes from assets/config.json, then localhost:8180.
final serverUrl = getServerUrl();

late final Client client;

Future<void> initializeClient() async {
  client = Client(await serverUrl)
    ..connectivityMonitor = FlutterConnectivityMonitor()
    ..authSessionManager = FlutterAuthSessionManager();
  await client.auth.initialize();
}
