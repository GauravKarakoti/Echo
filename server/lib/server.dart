import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';
import 'package:serverpod_cloud_storage/serverpod_cloud_storage.dart';

import 'src/generated/serverpod.dart';
import 'src/services/email_delivery_service.dart';

const _emailDelivery = EmailDeliveryService();

/// The starting point of the Serverpod server.
void run(List<String> args) async {
  final pod = Serverpod(args);

  pod.initializeAuthServices(
    tokenManagerBuilders: [
      JwtConfigFromPasswords(),
    ],
    identityProviderBuilders: [
      EmailIdpConfigFromPasswords(
        allowPasswordOnOtpRegistration: true,
        sendRegistrationVerificationCode: _sendRegistrationCode,
        sendPasswordResetVerificationCode: _sendPasswordResetCode,
        sendOtpLoginVerificationCode: _sendOtpLoginCode,
      ),
    ],
  );

  pod.addCloudStorage(
    await ServerpodCloudProvider.private(
      fallback: () => DatabaseCloudStorage('private'),
    ),
  );
  pod.addCloudStorage(
    await ServerpodCloudProvider.public(
      fallback: () => DatabaseCloudStorage('public'),
    ),
  );

  await pod.start();
}

void _sendRegistrationCode(
  Session session, {
  required String email,
  required UuidValue accountRequestId,
  required String verificationCode,
  required Transaction? transaction,
}) {
  _emailDelivery.sendCode(
    session,
    email: email,
    verificationCode: verificationCode,
    purpose: 'registration',
  );
}

void _sendPasswordResetCode(
  Session session, {
  required String email,
  required UuidValue passwordResetRequestId,
  required String verificationCode,
  required Transaction? transaction,
}) {
  _emailDelivery.sendCode(
    session,
    email: email,
    verificationCode: verificationCode,
    purpose: 'password reset',
  );
}

void _sendOtpLoginCode(
  Session session, {
  required String email,
  required UuidValue otpLoginRequestId,
  required String verificationCode,
  required Transaction? transaction,
}) {
  _emailDelivery.sendCode(
    session,
    email: email,
    verificationCode: verificationCode,
    purpose: 'sign-in',
  );
}
