// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../client.dart';
import '../theme.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  late final EmailOtpAuthController _controller;
  bool _creatingAccount = false;

  @override
  void initState() {
    super.initState();
    _controller = EmailOtpAuthController(
      client: client,
      allowPasswordSignIn: true,
      onError: (error) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$error')),
        );
      },
    )..addListener(_onChanged);
    _controller.togglePasswordSignIn();
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _controller
      ..removeListener(_onChanged)
      ..dispose();
    super.dispose();
  }

  Future<void> _submitStart() async {
    if (_creatingAccount) {
      await _controller.startOtpLogin();
      return;
    }
    await _controller.login();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Echo',
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -1,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Voice notes for the work you actually do.',
                  style: TextStyle(color: echoMuted, fontSize: 16),
                ),
                const SizedBox(height: 32),
                ..._buildForm(),
                if (_controller.errorMessage != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    _controller.errorMessage!,
                    style: const TextStyle(color: Color(0xFFFF6B6B)),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildForm() {
    switch (_controller.currentScreen) {
      case EmailOtpFlowScreen.start:
        return [
          TextField(
            controller: _controller.emailController,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(labelText: 'Email'),
          ),
          const SizedBox(height: 12),
          if (!_creatingAccount)
            TextField(
              controller: _controller.passwordController,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Password'),
            ),
          if (_creatingAccount)
            const Text(
              'We will email a verification code through Brevo when it is configured. On local development the code is also printed in the Serverpod log.',
              style: TextStyle(color: echoMuted),
            ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: _controller.isLoading ? null : _submitStart,
            child: _controller.isLoading
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(_creatingAccount ? 'Send verification code' : 'Sign in'),
          ),
          TextButton(
            onPressed: _controller.isLoading
                ? null
                : () => setState(() => _creatingAccount = !_creatingAccount),
            child: Text(
              _creatingAccount
                  ? 'Already have an account? Sign in'
                  : 'Need an account? Sign up',
            ),
          ),
          if (!_creatingAccount)
            TextButton(
              onPressed: _controller.isLoading
                  ? null
                  : () => _controller.navigateTo(
                      EmailOtpFlowScreen.requestPasswordReset,
                    ),
              child: const Text('Forgot password'),
            ),
        ];
      case EmailOtpFlowScreen.verify:
        return [
          const Text('Enter the verification code sent to your email.'),
          const SizedBox(height: 12),
          TextField(
            controller: _controller.verificationCodeController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Verification code'),
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: _controller.isLoading ? null : _controller.verifyOtpCode,
            child: const Text('Verify'),
          ),
          TextButton(
            onPressed: _controller.isLoading
                ? null
                : _controller.resendVerificationCode,
            child: const Text('Resend code'),
          ),
        ];
      case EmailOtpFlowScreen.completeRegistration:
        return [
          const Text('Finish creating your account.'),
          const SizedBox(height: 12),
          if (_controller.otpAllowPassword)
            TextField(
              controller: _controller.passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password (min 8 characters)',
              ),
            ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: _controller.isLoading
                ? null
                : () async {
                    if (_controller.otpAllowPassword &&
                        !_controller.isRegistrationPasswordExpanded) {
                      _controller.toggleRegistrationPassword();
                    }
                    await _controller.finishOtpRegistration();
                  },
            child: const Text('Create account'),
          ),
        ];
      case EmailOtpFlowScreen.requestPasswordReset:
        return [
          TextField(
            controller: _controller.emailController,
            decoration: const InputDecoration(labelText: 'Email'),
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: _controller.isLoading
                ? null
                : _controller.startPasswordReset,
            child: const Text('Send reset code'),
          ),
          TextButton(
            onPressed: _controller.navigateBack,
            child: const Text('Back to sign in'),
          ),
        ];
      case EmailOtpFlowScreen.verifyPasswordReset:
        return [
          TextField(
            controller: _controller.verificationCodeController,
            decoration: const InputDecoration(labelText: 'Reset code'),
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: _controller.isLoading
                ? null
                : _controller.verifyPasswordResetCode,
            child: const Text('Verify reset code'),
          ),
        ];
      case EmailOtpFlowScreen.completePasswordReset:
        return [
          TextField(
            controller: _controller.passwordController,
            obscureText: true,
            decoration: const InputDecoration(labelText: 'New password'),
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: _controller.isLoading
                ? null
                : _controller.finishPasswordReset,
            child: const Text('Update password'),
          ),
        ];
    }
  }
}
