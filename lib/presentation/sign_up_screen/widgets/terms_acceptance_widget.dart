import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

/// Terms of service and privacy policy acceptance widget
class TermsAcceptanceWidget extends StatefulWidget {
  final bool isAccepted;
  final Function(bool) onChanged;

  const TermsAcceptanceWidget({
    super.key,
    required this.isAccepted,
    required this.onChanged,
  });

  @override
  State<TermsAcceptanceWidget> createState() => _TermsAcceptanceWidgetState();
}

class _TermsAcceptanceWidgetState extends State<TermsAcceptanceWidget> {
  void _showTermsDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Terms of Service'),
        content: SingleChildScrollView(
          child: Text(
            'By creating an account, you agree to:\n\n'
            '1. Provide accurate and complete information\n'
            '2. Maintain the security of your account credentials\n'
            '3. Accept responsibility for all activities under your account\n'
            '4. Comply with all applicable banking regulations\n'
            '5. Allow us to use your data for fraud detection\n'
            '6. Receive important account notifications\n\n'
            'FlexBank reserves the right to suspend or terminate accounts that violate these terms.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showPrivacyDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Privacy Policy'),
        content: SingleChildScrollView(
          child: Text(
            'FlexBank Privacy Policy:\n\n'
            '1. We collect personal and financial information to provide banking services\n'
            '2. Your data is encrypted using banking-grade security\n'
            '3. We use AI-powered fraud detection to protect your account\n'
            '4. Emergency contacts are only contacted in case of suspected fraud\n'
            '5. We do not sell your personal information to third parties\n'
            '6. You can request data deletion at any time\n\n'
            'For full privacy policy, visit flexbank.com/privacy',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: theme.colorScheme.outline.withValues(alpha: 0.2),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 6.w,
            height: 6.w,
            child: Checkbox(
              value: widget.isAccepted,
              onChanged: (value) => widget.onChanged(value ?? false),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          SizedBox(width: 3.w),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  height: 1.5,
                ),
                children: [
                  const TextSpan(text: 'I agree to FlexBank\'s '),
                  TextSpan(
                    text: 'Terms of Service',
                    style: TextStyle(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w600,
                      decoration: TextDecoration.underline,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = _showTermsDialog,
                  ),
                  const TextSpan(text: ' and '),
                  TextSpan(
                    text: 'Privacy Policy',
                    style: TextStyle(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w600,
                      decoration: TextDecoration.underline,
                    ),
                    recognizer: TapGestureRecognizer()
                      ..onTap = _showPrivacyDialog,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
