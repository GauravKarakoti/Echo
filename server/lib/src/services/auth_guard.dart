import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';

import '../generated/protocol.dart';

/// Reads the authenticated user's id from the session.
class AuthGuard {
  const AuthGuard();

  /// Returns the signed-in user's UUID or throws [EchoException].
  UuidValue requireUserId(Session session) {
    final userId = session.authenticated?.authUserId;
    if (userId == null) {
      throw EchoException(message: 'You must be signed in to do that.');
    }
    return userId;
  }

  /// Channel name for a user's private note events.
  String notesChannel(UuidValue userId) => 'echo-notes-$userId';
}
