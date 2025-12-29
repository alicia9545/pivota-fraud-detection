import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

/// Logo section widget displaying FlexBank branding
class LogoSectionWidget extends StatelessWidget {
  const LogoSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: Container(
        width: 30.w,
        height: 30.w,
        decoration: BoxDecoration(
          color: theme.colorScheme.primary.withValues(alpha: 0.1),
          shape: BoxShape.circle,
        ),
        child: Center(
          child: _buildLogo(theme),
        ),
      ),
    );
  }

  Widget _buildLogo(ThemeData theme) {
    return SizedBox(
      width: 20.w,
      height: 20.w,
      child: CustomPaint(
        painter: _FlexBankLogoPainter(
          primaryColor: theme.colorScheme.primary,
        ),
      ),
    );
  }
}

/// Custom painter for FlexBank logo
class _FlexBankLogoPainter extends CustomPainter {
  final Color primaryColor;

  _FlexBankLogoPainter({required this.primaryColor});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.fill;

    final strokePaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.08
      ..strokeCap = StrokeCap.round;

    // Draw stylized "F" for FlexBank
    final path = Path();

    // Vertical line of F
    path.moveTo(size.width * 0.3, size.height * 0.2);
    path.lineTo(size.width * 0.3, size.height * 0.8);

    // Top horizontal line
    path.moveTo(size.width * 0.3, size.height * 0.2);
    path.lineTo(size.width * 0.7, size.height * 0.2);

    // Middle horizontal line
    path.moveTo(size.width * 0.3, size.height * 0.45);
    path.lineTo(size.width * 0.6, size.height * 0.45);

    canvas.drawPath(path, strokePaint);

    // Draw accent circle
    canvas.drawCircle(
      Offset(size.width * 0.7, size.height * 0.2),
      size.width * 0.06,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
