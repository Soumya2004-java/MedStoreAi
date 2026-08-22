import 'package:flutter/material.dart';

import '../app/app_services.dart';
import '../app/route_paths.dart';
import '../widgets/common_widgets.dart';

enum _AuthRole { patient, doctor, admin }

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _otpController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _useOtp = false;
  bool _otpSent = false;
  bool _isSendingOtp = false;
  bool _isSubmitting = false;
  _AuthRole _selectedRole = _AuthRole.patient;

  @override
  void dispose() {
    _emailController.dispose();
    _phoneController.dispose();
    _otpController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    if (_useOtp) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Phone OTP login is not available in this offline app.',
          ),
        ),
      );
      return;
    }

    setState(() => _isSubmitting = true);
    try {
      await AppServicesScope.of(context).authRepository.login(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );
      if (!mounted) return;
      _navigateForRole(_selectedRole);
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  Future<void> _sendOtp() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSendingOtp = true);

    setState(() => _isSendingOtp = false);
    if (mounted)
      _showError('Phone OTP login is not available in this offline app.');
  }

  void _navigateForRole(_AuthRole role) {
    final destination = switch (role) {
      _AuthRole.patient => RoutePaths.home,
      _AuthRole.doctor => RoutePaths.doctorDashboard,
      _AuthRole.admin => RoutePaths.adminPanel,
    };
    Navigator.pushNamedAndRemoveUntil(context, destination, (_) => false);
  }

  void _showError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const DecorativeBackdrop(style: BackdropStyle.ocean),
          SafeArea(
            top: true,
            bottom: false,
            left: false,
            right: false,
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 460),
                  child: RoundedCard(
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Welcome back',
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Sign in to continue your health journey.',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 18),
                          SegmentedButton<_AuthRole>(
                            segments: const [
                              ButtonSegment<_AuthRole>(
                                value: _AuthRole.patient,
                                label: Text('Patient'),
                                icon: Icon(Icons.person_outline),
                              ),
                              ButtonSegment<_AuthRole>(
                                value: _AuthRole.doctor,
                                label: Text('Doctor'),
                                icon: Icon(Icons.medical_information_outlined),
                              ),
                              ButtonSegment<_AuthRole>(
                                value: _AuthRole.admin,
                                label: Text('Admin'),
                                icon: Icon(Icons.admin_panel_settings_outlined),
                              ),
                            ],
                            selected: {_selectedRole},
                            onSelectionChanged: (selection) {
                              setState(() => _selectedRole = selection.first);
                            },
                          ),
                          const SizedBox(height: 12),
                          SegmentedButton<bool>(
                            segments: const [
                              ButtonSegment<bool>(
                                value: false,
                                label: Text('Email login'),
                              ),
                              ButtonSegment<bool>(
                                value: true,
                                label: Text('Phone OTP'),
                              ),
                            ],
                            selected: {_useOtp},
                            onSelectionChanged: (selection) {
                              setState(() => _useOtp = selection.first);
                            },
                          ),
                          const SizedBox(height: 12),
                          if (_useOtp) ...[
                            TextFormField(
                              controller: _phoneController,
                              keyboardType: TextInputType.phone,
                              decoration: const InputDecoration(
                                labelText: 'Phone number',
                                prefixIcon: Icon(Icons.phone_outlined),
                              ),
                              validator: (value) {
                                if (!_useOtp) return null;
                                if ((value ?? '').trim().length < 10) {
                                  return 'Enter a valid phone number';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 10),
                            if (!_otpSent) ...[
                              PrimaryButton(
                                label: _isSendingOtp
                                    ? 'Sending...'
                                    : 'Send OTP',
                                onPressed: _isSendingOtp
                                    ? null
                                    : () {
                                        _sendOtp();
                                      },
                              ),
                              const SizedBox(height: 12),
                            ] else ...[
                              TextFormField(
                                controller: _otpController,
                                keyboardType: TextInputType.number,
                                decoration: const InputDecoration(
                                  labelText: 'OTP',
                                  prefixIcon: Icon(Icons.password_outlined),
                                ),
                                validator: (value) {
                                  if (!_useOtp) return null;
                                  if ((value ?? '').trim().length < 4) {
                                    return 'Enter valid OTP';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 12),
                            ],
                          ] else ...[
                            TextFormField(
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              decoration: const InputDecoration(
                                labelText: 'Email',
                                prefixIcon: Icon(Icons.mail_outline),
                              ),
                              validator: (value) {
                                final email = value?.trim() ?? '';
                                if (email.isEmpty || !email.contains('@')) {
                                  return 'Enter a valid email';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 12),
                            TextFormField(
                              controller: _passwordController,
                              obscureText: _obscurePassword,
                              decoration: InputDecoration(
                                labelText: 'Password',
                                prefixIcon: const Icon(Icons.lock_outline),
                                suffixIcon: IconButton(
                                  onPressed: () => setState(
                                    () => _obscurePassword = !_obscurePassword,
                                  ),
                                  icon: Icon(
                                    _obscurePassword
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                  ),
                                ),
                              ),
                              validator: (value) {
                                if ((value ?? '').length < 6) {
                                  return 'Password must be at least 6 characters';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 18),
                          ],
                          PrimaryButton(
                            label: _isSubmitting
                                ? 'Signing in...'
                                : _useOtp
                                ? 'Verify and login'
                                : 'Login',
                            onPressed: _isSubmitting ? null : _submit,
                          ),
                          const SizedBox(height: 10),
                          Align(
                            alignment: Alignment.center,
                            child: TextButton(
                              onPressed: () => Navigator.pushNamed(
                                context,
                                RoutePaths.register,
                              ),
                              child: const Text(
                                "Don't have an account? Register",
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: const [
                              Expanded(child: Divider()),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 8),
                                child: Text('or'),
                              ),
                              Expanded(child: Divider()),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Expanded(
                                child: SecondaryButton(
                                  label: 'Google',
                                  onPressed: () => _showError(
                                    'Google sign-in is not available yet.',
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: SecondaryButton(
                                  label: 'Apple',
                                  onPressed: () => _showError(
                                    'Apple sign-in is not available yet.',
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
