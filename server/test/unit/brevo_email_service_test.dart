import 'package:server/src/services/brevo_email_service.dart';
import 'package:test/test.dart';

void main() {
  test('BrevoSendResult keeps failure details without an API key', () {
    const result = BrevoSendResult(
      success: false,
      message:
          'Brevo is not configured. Set brevoApiKey and brevoSenderEmail in server secrets.',
    );

    expect(result.success, isFalse);
    expect(result.message, contains('brevoApiKey'));
    expect(result.message, isNot(contains('xkeysib-')));
  });
}
