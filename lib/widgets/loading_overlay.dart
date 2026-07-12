import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// Semi-transparent full-screen overlay shown while the resume is being
/// parsed and scored against the job description.
///
/// Wrap the screen content in a [Stack] and conditionally render this
/// on top:
/// ```dart
/// Stack(
///   children: [
///     ScreenContent(),
///     if (isAnalyzing) const LoadingOverlay(),
///   ],
/// )
/// ```
class LoadingOverlay extends StatelessWidget {
  /// Message shown under the spinner. Defaults to a generic analysis message.
  final String message;

  const LoadingOverlay({
    super.key,
    this.message = 'Analyzing your resume…',
  });

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: ColoredBox(
        color: AppColors.textPrimary.withValues(alpha: 0.45),
        child: Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 32),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(20),
              boxShadow: AppColors.elevatedShadow,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 44,
                  height: 44,
                  child: CircularProgressIndicator(
                    strokeWidth: 3.2,
                    valueColor: const AlwaysStoppedAnimation(AppColors.primary),
                  ),
                ).animate(onPlay: (c) => c.repeat()).shimmer(
                      duration: 1200.ms,
                      color: AppColors.secondary,
                    ),
                const SizedBox(height: 20),
                Text(message, style: AppTextStyles.labelLarge),
                const SizedBox(height: 6),
                Text(
                  'Matching keywords and scoring your fit',
                  style: AppTextStyles.bodySmall,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}