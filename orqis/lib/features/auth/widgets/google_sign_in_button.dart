import 'package:flutter/material.dart';
import 'package:orqis/core/locale/app_strings.dart';
import 'package:orqis/core/theme/app_colors.dart';
import 'package:orqis/core/theme/app_typography.dart';

class GoogleSignInButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final bool isLoading;

  const GoogleSignInButton({
    super.key,
    this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 54,
      width: double.infinity,
      child: OutlinedButton(
        onPressed: isLoading ? null : onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: AppColors.surface,
          side: const BorderSide(color: Color(0xFFDDE3E8), width: 1.2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16),
        ),
        child: isLoading
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomPaint(
                    size: const Size(20, 20),
                    painter: _GoogleLogoPainter(),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    AppStrings.of(context).continueWithGoogle,
                    style: AppTypography.labelLarge.copyWith(
                      color: AppColors.onSurface,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

class _GoogleLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;
    final center = Offset(w / 2, h / 2);
    final radius = w / 2;

    final paint = Paint()..style = PaintingStyle.fill;

    // Blue
    paint.color = const Color(0xFF4285F4);
    final bluePath = Path()
      ..moveTo(center.dx, center.dy)
      ..lineTo(center.dx + radius, center.dy)
      ..arcTo(
        Rect.fromCircle(center: center, radius: radius),
        0,
        -0.785,
        false,
      )
      ..close();
    canvas.drawPath(bluePath, paint);

    // Red
    paint.color = const Color(0xFFEA4335);
    final redPath = Path()
      ..moveTo(center.dx, center.dy)
      ..lineTo(center.dx + radius * 0.707, center.dy - radius * 0.707)
      ..arcTo(
        Rect.fromCircle(center: center, radius: radius),
        -0.785,
        -1.57,
        false,
      )
      ..close();
    canvas.drawPath(redPath, paint);

    // Yellow
    paint.color = const Color(0xFFFBBC05);
    final yellowPath = Path()
      ..moveTo(center.dx, center.dy)
      ..lineTo(center.dx - radius * 0.707, center.dy - radius * 0.707)
      ..arcTo(
        Rect.fromCircle(center: center, radius: radius),
        -2.355,
        -1.57,
        false,
      )
      ..close();
    canvas.drawPath(yellowPath, paint);

    // Green
    paint.color = const Color(0xFF34A853);
    final greenPath = Path()
      ..moveTo(center.dx, center.dy)
      ..lineTo(center.dx - radius * 0.707, center.dy + radius * 0.707)
      ..arcTo(
        Rect.fromCircle(center: center, radius: radius),
        2.355,
        -1.57,
        false,
      )
      ..close();
    canvas.drawPath(greenPath, paint);

    // Center cutout for 'G' shape
    paint.color = Colors.white;
    canvas.drawCircle(center, radius * 0.58, paint);

    // Horizontal bar of 'G'
    paint.color = const Color(0xFF4285F4);
    final barRect = Rect.fromLTRB(
      center.dx,
      center.dy - radius * 0.22,
      center.dx + radius,
      center.dy + radius * 0.22,
    );
    canvas.drawRect(barRect, paint);

    // Clear inner sector of bar
    paint.color = Colors.white;
    final innerCutout = Path()
      ..moveTo(center.dx, center.dy)
      ..lineTo(center.dx + radius * 0.58, center.dy - radius * 0.22)
      ..lineTo(center.dx, center.dy - radius * 0.58)
      ..close();
    canvas.drawPath(innerCutout, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
