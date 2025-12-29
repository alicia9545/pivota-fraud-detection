import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import './widgets/email_input_widget.dart';
import './widgets/forgot_password_widget.dart';
import './widgets/logo_section_widget.dart';
import './widgets/password_input_widget.dart';
import './widgets/sign_in_button_widget.dart';
import './widgets/sign_up_link_widget.dart';

/// Sign In Screen for Pivota mobile banking application
/// Provides secure authentication with email/password and biometric options
class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _isLoading = false;
  bool _obscurePassword = true;
  String? _emailError;
  String? _passwordError;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  /// Validates email format in real-time
  void _validateEmail(String value) {
    setState(() {
      if (value.isEmpty) {
        _emailError = null;
      } else if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
        _emailError = 'Please enter a valid email address';
      } else {
        _emailError = null;
      }
    });
  }

  /// Validates password strength in real-time
  void _validatePassword(String value) {
    setState(() {
      if (value.isEmpty) {
        _passwordError = null;
      } else if (value.length < 8) {
        _passwordError = 'Password must be at least 8 characters';
      } else {
        _passwordError = null;
      }
    });
  }

  /// Handles sign in authentication
  Future<void> _handleSignIn() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() => _isLoading = true);

    try {
      // Simulate authentication delay
      await Future.delayed(const Duration(seconds: 2));

      // Mock credentials validation
      final email = _emailController.text.trim();
      final password = _passwordController.text;

      if (email == 'demo@pivota.com' && password == 'Demo@123') {
        // Success - navigate to home screen
        if (mounted) {
          Navigator.pushReplacementNamed(context, '/home-screen');
        }
      } else {
        // Show error message
        if (mounted) {
          _showErrorDialog(
              'Invalid credentials. Please check your email and password.');
        }
      }
    } catch (e) {
      if (mounted) {
        _showErrorDialog(
            'Network error. Please check your connection and try again.');
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  /// Shows error dialog with banking-compliant message
  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Sign In Failed',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        content: Text(
          message,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  /// Toggles password visibility
  void _togglePasswordVisibility() {
    setState(() => _obscurePassword = !_obscurePassword);
  }

  /// Navigates to forgot password flow
  void _handleForgotPassword() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Password reset link will be sent to your email'),
        duration: Duration(seconds: 3),
      ),
    );
  }

  /// Navigates to sign up screen
  void _handleSignUp() {
    Navigator.pushNamed(context, '/sign-up-screen');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: MediaQuery.of(context).size.height -
                    MediaQuery.of(context).padding.top -
                    MediaQuery.of(context).padding.bottom,
              ),
              child: IntrinsicHeight(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 6.w),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(height: 8.h),

                        // Logo Section
                        LogoSectionWidget(),

                        SizedBox(height: 6.h),

                        // Welcome Text
                        Text(
                          'Welcome Back',
                          style: theme.textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: theme.colorScheme.onSurface,
                          ),
                          textAlign: TextAlign.center,
                        ),

                        SizedBox(height: 1.h),

                        Text(
                          'Sign in to continue to your account',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                          textAlign: TextAlign.center,
                        ),

                        SizedBox(height: 4.h),

                        // Email Input
                        EmailInputWidget(
                          controller: _emailController,
                          onChanged: _validateEmail,
                          errorText: _emailError,
                          enabled: !_isLoading,
                        ),

                        SizedBox(height: 2.h),

                        // Password Input
                        PasswordInputWidget(
                          controller: _passwordController,
                          obscureText: _obscurePassword,
                          onChanged: _validatePassword,
                          errorText: _passwordError,
                          enabled: !_isLoading,
                          onToggleVisibility: _togglePasswordVisibility,
                        ),

                        SizedBox(height: 1.h),

                        // Forgot Password Link
                        ForgotPasswordWidget(
                          onTap: _handleForgotPassword,
                        ),

                        SizedBox(height: 4.h),

                        // Sign In Button
                        SignInButtonWidget(
                          onPressed: _handleSignIn,
                          isLoading: _isLoading,
                          isEnabled: _emailError == null &&
                              _passwordError == null &&
                              _emailController.text.isNotEmpty &&
                              _passwordController.text.isNotEmpty,
                        ),

                        const Spacer(),

                        SizedBox(height: 3.h),

                        // Sign Up Link
                        SignUpLinkWidget(
                          onTap: _handleSignUp,
                        ),

                        SizedBox(height: 3.h),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
