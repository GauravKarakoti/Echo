import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:serverpod/serverpod.dart';

/// Sends email through Brevo's free transactional API.
///
/// Free plan: 300 emails per day, no credit card. Echo never switches to a
/// paid Brevo plan automatically. The API key stays in server secrets.
class BrevoEmailService {
  BrevoEmailService({http.Client? httpClient})
    : _httpClient = httpClient ?? http.Client();

  final http.Client _httpClient;

  static const endpoint = 'https://api.brevo.com/v3/smtp/email';

  BrevoConfig? readConfig(Session session) {
    final apiKey = session.passwords['brevoApiKey']?.trim();
    final senderEmail = session.passwords['brevoSenderEmail']?.trim();
    final senderName =
        session.passwords['brevoSenderName']?.trim().isNotEmpty == true
        ? session.passwords['brevoSenderName']!.trim()
        : 'Echo';

    if (apiKey == null ||
        apiKey.isEmpty ||
        senderEmail == null ||
        senderEmail.isEmpty) {
      return null;
    }

    return BrevoConfig(
      apiKey: apiKey,
      senderEmail: senderEmail,
      senderName: senderName,
    );
  }

  Future<BrevoSendResult> send(
    Session session, {
    required String toEmail,
    required String subject,
    required String textContent,
    String? htmlContent,
  }) async {
    final config = readConfig(session);
    if (config == null) {
      return const BrevoSendResult(
        success: false,
        message:
            'Brevo is not configured. Set brevoApiKey and brevoSenderEmail in server secrets.',
      );
    }

    final recipient = toEmail.trim();
    if (recipient.isEmpty || !recipient.contains('@')) {
      return const BrevoSendResult(
        success: false,
        message: 'A valid recipient email is required.',
      );
    }

    try {
      final response = await _httpClient
          .post(
            Uri.parse(endpoint),
            headers: {
              'accept': 'application/json',
              'content-type': 'application/json',
              'api-key': config.apiKey,
            },
            body: jsonEncode({
              'sender': {
                'name': config.senderName,
                'email': config.senderEmail,
              },
              'to': [
                {'email': recipient},
              ],
              'subject': subject,
              'textContent': textContent,
              'htmlContent': (htmlContent != null && htmlContent.isNotEmpty)
                  ? htmlContent
                  : _asHtml(textContent),
            }),
          )
          .timeout(const Duration(seconds: 20));

      if (response.statusCode == 429) {
        return BrevoSendResult(
          success: false,
          statusCode: response.statusCode,
          message:
              'Brevo rate limit or daily free quota reached. Try again later.',
        );
      }
      if (response.statusCode < 200 || response.statusCode >= 300) {
        session.log(
          'Brevo send failed with HTTP ${response.statusCode}.',
          level: LogLevel.warning,
        );
        return BrevoSendResult(
          success: false,
          statusCode: response.statusCode,
          message:
              'Brevo rejected the email (HTTP ${response.statusCode}). Check the API key and verified sender.',
        );
      }
      if (response.body.trim().isEmpty) {
        return BrevoSendResult(
          success: false,
          statusCode: response.statusCode,
          message: 'Brevo returned an empty response.',
        );
      }

      return BrevoSendResult(
        success: true,
        statusCode: response.statusCode,
        message: 'Email sent through Brevo.',
      );
    } catch (error, stackTrace) {
      session.log(
        'Brevo send error: $error',
        level: LogLevel.warning,
        exception: error,
        stackTrace: stackTrace,
      );
      return const BrevoSendResult(
        success: false,
        message: 'Could not reach Brevo. Check the network and try again.',
      );
    }
  }

  static String _asHtml(String text) {
    final escaped = text
        .replaceAll('&', '&amp;')
        .replaceAll('<', '&lt;')
        .replaceAll('>', '&gt;')
        .replaceAll('"', '&quot;')
        .replaceAll('\n', '<br>');
    return '<p>$escaped</p>';
  }
}

class BrevoConfig {
  const BrevoConfig({
    required this.apiKey,
    required this.senderEmail,
    required this.senderName,
  });

  final String apiKey;
  final String senderEmail;
  final String senderName;
}

class BrevoSendResult {
  const BrevoSendResult({
    required this.success,
    required this.message,
    this.statusCode,
  });

  final bool success;
  final String message;
  final int? statusCode;
}
