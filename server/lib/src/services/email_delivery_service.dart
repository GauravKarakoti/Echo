import 'package:serverpod/serverpod.dart';

import 'brevo_email_service.dart';

/// Sends auth emails through Brevo's free cloud API.
///
/// Development always logs the code. If Brevo is configured, the same code is
/// also emailed. Credentials stay on the server.
class EmailDeliveryService {
  EmailDeliveryService({BrevoEmailService? brevo})
    : _brevo = brevo ?? BrevoEmailService();

  final BrevoEmailService _brevo;

  Future<void> sendCode(
    Session session, {
    required String email,
    required String verificationCode,
    required String purpose,
  }) async {
    session.log('[EmailIDP] $purpose code ($email): $verificationCode');

    if (session.serverpod.runMode == 'test') {
      return;
    }

    final result = await _brevo.send(
      session,
      toEmail: email,
      subject: 'Your Echo $purpose code',
      textContent:
          'Your Echo $purpose code is $verificationCode.\n\nIf you did not request this, ignore this email.',
    );

    if (!result.success) {
      session.log(
        '[EmailIDP] ${result.message}',
        level: LogLevel.warning,
      );
    }
  }
}
