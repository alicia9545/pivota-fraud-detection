import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_icon_widget.dart';
import './widgets/emergency_contacts_widget.dart';
import './widgets/registration_form_widget.dart';
import './widgets/security_badges_widget.dart';
import './widgets/terms_acceptance_widget.dart';

/// Sign Up Screen for new user registration with banking compliance
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _scrollController = ScrollController();

  // Form controllers
  final _fullNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _contact1NameController = TextEditingController();
  final _contact1PhoneController = TextEditingController();
  final _contact2NameController = TextEditingController();
  final _contact2PhoneController = TextEditingController();

  // Validation states
  bool _isFormValid = false;
  bool _isEmergencyContactsValid = false;
  bool _isTermsAccepted = false;
  bool _isLoading = false;
  double _registrationProgress = 0.0;

  @override
  void initState() {
    super.initState();
    _updateProgress();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _fullNameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _contact1NameController.dispose();
    _contact1PhoneController.dispose();
    _contact2NameController.dispose();
    _contact2PhoneController.dispose();
    super.dispose();
  }

  void _updateProgress() {
    setState(() {
      int completedSteps = 0;
      if (_fullNameController.text.isNotEmpty) completedSteps++;
      if (_phoneController.text.length >= 11) completedSteps++;
      if (_emailController.text.contains('@')) completedSteps++;
      if (_passwordController.text.length >= 8) completedSteps++;
      if (_contact1NameController.text.isNotEmpty &&
          _contact1PhoneController.text.length >= 11) {
        completedSteps++;
      }
      if (_contact2NameController.text.isNotEmpty &&
          _contact2PhoneController.text.length >= 11) {
        completedSteps++;
      }
      if (_isTermsAccepted) completedSteps++;

      _registrationProgress = completedSteps / 7;
    });
  }

  bool get _canCreateAccount {
    return _isFormValid &&
        _isEmergencyContactsValid &&
        _isTermsAccepted &&
        !_isLoading;
  }

  Future<void> _createAccount() async {
    if (!_canCreateAccount) return;

    setState(() => _isLoading = true);

    try {
      // Simulate account creation
      await Future.delayed(const Duration(seconds: 2));

      if (!mounted) return;

      // Show success dialog
      await _showSuccessDialog();

      if (!mounted) return;

      // Navigate to home screen
      Navigator.pushReplacementNamed(context, '/home-screen');
    } catch (e) {
      if (!mounted) return;

      _showErrorDialog('Account Creation Failed',
          'Unable to create your account. Please check your information and try again.');
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _showSuccessDialog() async {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                color: Theme.of(context)
                    .colorScheme
                    .primary
                    .withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: CustomIconWidget(
                iconName: 'check_circle',
                size: 15.w,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            SizedBox(height: 3.h),
            Text(
              'Account Created!',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 1.h),
            Text(
              'Welcome to Pivota. Your account has been successfully created.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Theme.of(context).colorScheme.onPrimary,
                padding: EdgeInsets.symmetric(vertical: 2.h),
              ),
              child: Text(
                'Continue',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showErrorDialog(String title, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: CustomAuthAppBar(
        showBackButton: true,
        onBackPressed: () => Navigator.pop(context),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Progress Indicator
            Container(
              padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Create Account',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        '${(_registrationProgress * 100).toInt()}%',
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 1.h),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: _registrationProgress,
                      minHeight: 0.8.h,
                      backgroundColor:
                          theme.colorScheme.outline.withValues(alpha: 0.2),
                      valueColor: AlwaysStoppedAnimation<Color>(
                          theme.colorScheme.primary),
                    ),
                  ),
                ],
              ),
            ),

            // Scrollable Form Content
            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                padding: EdgeInsets.symmetric(horizontal: 5.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 2.h),

                    // Registration Form
                    RegistrationFormWidget(
                      fullNameController: _fullNameController,
                      phoneController: _phoneController,
                      emailController: _emailController,
                      passwordController: _passwordController,
                      formKey: _formKey,
                      onValidationChanged: (isValid) {
                        setState(() => _isFormValid = isValid);
                        _updateProgress();
                      },
                    ),
                    SizedBox(height: 4.h),

                    // Emergency Contacts
                    EmergencyContactsWidget(
                      contact1NameController: _contact1NameController,
                      contact1PhoneController: _contact1PhoneController,
                      contact2NameController: _contact2NameController,
                      contact2PhoneController: _contact2PhoneController,
                      onValidationChanged: (isValid) {
                        setState(() => _isEmergencyContactsValid = isValid);
                        _updateProgress();
                      },
                    ),
                    SizedBox(height: 4.h),

                    // Security Badges
                    const SecurityBadgesWidget(),
                    SizedBox(height: 3.h),

                    // Terms Acceptance
                    TermsAcceptanceWidget(
                      isAccepted: _isTermsAccepted,
                      onChanged: (value) {
                        setState(() => _isTermsAccepted = value);
                        _updateProgress();
                      },
                    ),
                    SizedBox(height: 3.h),

                    // Create Account Button
                    SizedBox(
                      width: double.infinity,
                      height: 7.h,
                      child: ElevatedButton(
                        onPressed: _canCreateAccount ? _createAccount : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _canCreateAccount
                              ? theme.colorScheme.primary
                              : theme.colorScheme.onSurfaceVariant
                                  .withValues(alpha: 0.12),
                          foregroundColor: _canCreateAccount
                              ? theme.colorScheme.onPrimary
                              : theme.colorScheme.onSurfaceVariant
                                  .withValues(alpha: 0.38),
                        ),
                        child: _isLoading
                            ? SizedBox(
                                width: 5.w,
                                height: 5.w,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    theme.colorScheme.onPrimary,
                                  ),
                                ),
                              )
                            : Text(
                                'Create Account',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                      ),
                    ),
                    SizedBox(height: 3.h),

                    // Sign In Link
                    Center(
                      child: TextButton(
                        onPressed: () => Navigator.pushReplacementNamed(
                            context, '/sign-in-screen'),
                        child: RichText(
                          text: TextSpan(
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                            children: [
                              const TextSpan(text: 'Already have an account? '),
                              TextSpan(
                                text: 'Sign In',
                                style: TextStyle(
                                  color: theme.colorScheme.primary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 3.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
