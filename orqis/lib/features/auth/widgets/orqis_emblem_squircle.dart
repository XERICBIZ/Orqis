import 'package:flutter/material.dart';
import 'package:orqis/core/theme/app_colors.dart';

class OrqisEmblemSquircle extends StatelessWidget {
  final double size;
  final bool showStatusDot;

  const OrqisEmblemSquircle({
    super.key,
    this.size = 64,
    this.showStatusDot = false,
  });

  @override
  Widget build(BuildContext context) {
    final double logoHeight = size;
    final double logoWidth = logoHeight * (138.0 / 167.0);

    return Center(
      child: Image.asset(
        'assets/logos/orqis_logo.png',
        width: logoWidth,
        height: logoHeight,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) => Icon(
          Icons.bubble_chart_rounded,
          color: AppColors.primary,
          size: size * 0.7,
        ),
      ),
    );
  }
}
