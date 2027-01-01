import 'package:mailer/mailer.dart' as mailer;
import 'package:mailer/smtp_server.dart';
import 'package:serverpod/serverpod.dart';

/// Sends auth emails through free SMTP when configured.
///
/// Development always logs the code. Production uses SMTP if `smtpHost`,
/// `smtpUsername`, and `smtpPassword` are set. Gmail app passwords work
/// within Google's free sending limits. Credentials stay on the server.
class EmailDeliveryService {
  const EmailDeliveryService();

  Future<void> sendCode(
    Session session, {
    required String email,
    required String verificationCode,
    required String purpose,
  }) async {
    session.log('[EmailIDP] $purpose code ($email): $verificationCode');

    if (session.serverpod.runMode == 'development' ||
        session.serverpod.runMode == 'test') {
      return;
    }

    final host = session.passwords['smtpHost']?.trim();
    final username = session.passwords['smtpUsername']?.trim();
    final password = session.passwords['smtpPassword']?.trim();
    final from = session.passwords['smtpFrom']?.trim() ?? username;
    final port = int.tryParse(session.passwords['smtpPort'] ?? '') ?? 587;

    if (host == null ||
        host.isEmpty ||
        username == null ||
        username.isEmpty ||
        password == null ||
        password.isEmpty ||
        from == null ||
        from.isEmpty) {
      session.log(
        '[EmailIDP] SMTP is not configured. The verification code was logged only.',
        level: LogLevel.warning,
      );
      return;
    }

    final smtpServer = SmtpServer(
      host,
      port: port,
      username: username,
      password: password,
      ssl: port == 465,
      allowInsecure: false,
    );

    final message = mailer.Message()
      ..from = mailer.Address(from, 'Echo')
      ..recipients.add(email)
      ..subject = 'Your Echo $purpose code'
      ..text =
          'Your Echo $purpose code is $verificationCode.\n\nIf you did not request this, ignore this email.';

    await mailer.send(message, smtpServer);
  }
}
