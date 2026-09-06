import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:orqis/core/theme/app_colors.dart';
import 'package:orqis/core/theme/app_typography.dart';

class SplashScreen extends StatefulWidget {
  final bool autoNavigate;
  final Duration delay;
  final VoidCallback? onTransition;

  const SplashScreen({
    super.key,
    this.autoNavigate = true,
    this.delay = const Duration(milliseconds: 2200),
    this.onTransition,
  });

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  Timer? _timer;
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  late AnimationController _progressController;
  late Animation<double> _progressAnimation;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOutCubic,
    );
    _fadeController.forward();

    // Progress bar animates over the full splash delay duration
    _progressController = AnimationController(
      vsync: this,
      duration: widget.delay,
    );
    _progressAnimation = CurvedAnimation(
      parent: _progressController,
      curve: Curves.easeInOut,
    );
    _progressController.forward();

    if (widget.autoNavigate) {
      _timer = Timer(widget.delay, _proceed);
    }
  }

  void _proceed() {
    if (!mounted) return;
    if (widget.onTransition != null) {
      widget.onTransition!();
    } else {
      context.go('/welcome');
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _fadeController.dispose();
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _proceed,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            // Background delicate concentric curved arc lines
            Positioned.fill(
              child: CustomPaint(
                painter: _SplashBackgroundPainter(),
              ),
            ),
            SafeArea(
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Column(
                  children: [
                    const Spacer(flex: 2),

                    // Central Emblem & Wordmark Section
                    Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Semantics(
                            label: 'ORQIS Official Logo',
                            child: Image.asset(
                              'assets/logos/orqis_logo.png',
                              width: 175,
                              height: 212,
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) => Icon(
                                Icons.bubble_chart_rounded,
                                size: 160,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                          const SizedBox(height: 28),
                          Text(
                            'O R Q I S',
                            style: AppTypography.headlineLarge.copyWith(
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 6.0,
                              color: AppColors.onSurface,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Your health is one scan away.',
                            style: AppTypography.bodyMedium.copyWith(
                              fontSize: 15,
                              color: const Color(0xFF5A6065),
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          const SizedBox(height: 24),

                          // Animated loading bar
                          SizedBox(
                            width: 120,
                            child: AnimatedBuilder(
                              animation: _progressAnimation,
                              builder: (context, _) {
                                return ClipRRect(
                                  borderRadius: BorderRadius.circular(4),
                                  child: LinearProgressIndicator(
                                    value: _progressAnimation.value,
                                    minHeight: 5,
                                    backgroundColor: const Color(0xFFD1E5E1),
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      AppColors.primaryContainer,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),

                    const Spacer(flex: 3),

                    // Bottom Security Badge
                    Padding(
                      padding: const EdgeInsets.only(bottom: 24.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.shield_outlined,
                            size: 22,
                            color: AppColors.primaryContainer,
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'SECURE HEALTH TECHNOLOGY',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 1.8,
                              color: Color(0xFF5A6065),
                            ),
                          ),
                        ],
                      ),
                    ),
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

class _SplashBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF036459).withValues(alpha: 0.045)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    // Top-left soft circular arcs
    canvas.drawCircle(
      Offset(-size.width * 0.2, size.height * 0.1),
      size.width * 0.65,
      paint,
    );
    canvas.drawCircle(
      Offset(-size.width * 0.2, size.height * 0.1),
      size.width * 0.95,
      paint,
    );

    // Bottom-right soft circular arcs
    canvas.drawCircle(
      Offset(size.width * 1.15, size.height * 0.92),
      size.width * 0.55,
      paint,
    );
    canvas.drawCircle(
      Offset(size.width * 1.15, size.height * 0.92),
      size.width * 0.85,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
