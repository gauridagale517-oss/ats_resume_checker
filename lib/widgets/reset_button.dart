import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// Outlined "Start Over" button that clears the uploaded resume, job
/// description, and analysis results.
///
/// Kept visually secondary (outlined, not gradient-filled) so it never
/// competes with the primary "Analyze Resume" CTA.
class ResetButton extends StatelessWidget {
  /// Called when the user confirms they want to reset.
  final VoidCallback onPressed;

  const ResetButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: const Icon(Icons.refresh_rounded, size: 18),
      label: Text('Start Over', style: AppTextStyles.button.copyWith(
        color: AppColors.primary,
      )),
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.primary,
        side: const BorderSide(color: AppColors.primary, width: 1.5),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}