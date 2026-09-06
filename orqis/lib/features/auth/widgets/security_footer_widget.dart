import 'package:flutter/material.dart';
import 'package:orqis/core/locale/app_strings.dart';
import 'package:orqis/core/theme/app_colors.dart';

class SecurityFooterWidget extends StatelessWidget {
  final bool showSystemStatus;
  final bool showTerms;

  const SecurityFooterWidget({
    super.key,
    this.showSystemStatus = false,
    this.showTerms = true,
  });

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.shield_rounded,
                size: 14,
                color: AppColors.primary,
              ),
              const SizedBox(width: 6),
              Text(
                s.encrypted256Bit,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.2,
                  color: Color(0xFF71767A),
                ),
              ),
            ],
          ),
          if (showSystemStatus) ...[
            const SizedBox(height: 14),
            Text(
              s.systemStatusSecure,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.4,
                color: Color(0xFF71767A),
              ),
            ),
          ],
          if (showTerms) ...[
            const SizedBox(height: 6),
            Text(
              s.termsAndPrivacy,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: Color(0xFF8E9196),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
