import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:orqis/core/locale/app_strings.dart';
import 'package:orqis/core/theme/app_spacing.dart';
import 'package:orqis/shared/widgets/app_button.dart';
import 'package:orqis/shared/widgets/empty_state_widget.dart';
import 'package:orqis/shared/widgets/safe_image_widget.dart';

class ImagePreviewScreen extends StatelessWidget {
  final String? imagePath;

  const ImagePreviewScreen({super.key, this.imagePath});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final s = AppStrings.of(context);
    final hasImage = imagePath != null && imagePath!.isNotEmpty;

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: Text(s.preview),
        centerTitle: true,
        actions: const [SizedBox(width: 48)], // For balance
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.md,
          ),
          child: Column(
            children: [
              // Image Preview Card
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainer,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.04),
                        blurRadius: 20,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        if (hasImage)
                          SafeImageWidget(
                            imagePath: imagePath!,
                            fit: BoxFit.cover,
                          )
                        else
                          Center(
                            child: EmptyStateWidget(
                              icon: Icons.image_not_supported_rounded,
                              message: s.noImageAvailable,
                            ),
                          ),
                        // Quality Check Badge
                        if (hasImage)
                          Positioned(
                            top: 16,
                            right: 16,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFE6F4EA)
                                    .withValues(alpha: 0.9),
                                borderRadius: BorderRadius.circular(24),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.check_circle_rounded,
                                    size: 16,
                                    color: Color(0xFF137333),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    s.looksGood,
                                    style: const TextStyle(
                                      color: Color(0xFF137333),
                                      fontWeight: FontWeight.w600,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              // Instructions / Feedback
              Text(
                s.imageIsClear,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                s.imageClearHint,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.xl),
              // Action Buttons
              SizedBox(
                width: double.infinity,
                child: AppButton(
                  label: s.useThisImage,
                  onPressed: hasImage
                      ? () => context.push('/analyzing', extra: imagePath)
                      : null,
                  variant: AppButtonVariant.primary,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => context.pop(), // Returns to camera
                  icon: const Icon(Icons.refresh_rounded),
                  label: Text(s.retake),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

