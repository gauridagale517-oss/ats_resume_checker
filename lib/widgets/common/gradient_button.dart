import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';

/// A pill/rounded button filled with a gradient, used for primary
/// calls-to-action ("Analyze Resume", etc).
///
/// Supports a loading state (spinner replaces the label + icon) and
/// a disabled state (desaturated, non-interactive).
///
/// Example:
/// ```dart
/// GradientButton(
///   label: 'Analyze Resume',
///   icon: Icons.search_rounded,
///   isLoading: isAnalyzing,
///   onPressed: canAnalyze ? _runAnalysis : null,
/// )
/// ```
class GradientButton extends StatelessWidget {
  /// Button label text.
  final String label;

  /// Optional leading icon, hidden while [isLoading] is true.
  final IconData? icon;

  /// Called when tapped. Pass `null` to disable the button.
  final VoidCallback? onPressed;

  /// Shows a spinner in place of the label/icon when true. The button
  /// remains visually present but becomes non-interactive.
  final bool isLoading;

  /// Gradient used for the fill. Defaults to [AppColors.buttonGradient].
  final Gradient gradient;

  /// Horizontal/vertical padding inside the button.
  final EdgeInsetsGeometry padding;

  /// Whether the button should stretch to fill its parent's width.
  final bool fullWidth;

  const GradientButton({
    super.key,
    required this.label,
    this.icon,
    required this.onPressed,
    this.isLoading = false,
    this.gradient = AppColors.buttonGradient,
    this.padding = const EdgeInsets.symmetric(horizontal: 32, vertical: 18),
    this.fullWidth = false,
  });

  bool get _isDisabled => onPressed == null || isLoading;

  @override
  Widget build(BuildContext context) {
    final button = Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: _isDisabled ? null : onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: padding,
          decoration: BoxDecoration(
            gradient: _isDisabled ? null : gradient,
            color: _isDisabled ? AppColors.textHint.withValues(alpha: 0.4) : null,
            borderRadius: BorderRadius.circular(12),
            boxShadow: _isDisabled ? null : AppColors.elevatedShadow,
          ),
          child: Row(
            mainAxisSize: fullWidth ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (isLoading) ...[
                const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.2,
                    valueColor: AlwaysStoppedAnimation(Colors.white),
                  ),
                ),
                const SizedBox(width: 12),
                Text('Analyzing…', style: AppTextStyles.button.copyWith(color: Colors.white)),
              ] else ...[
                if (icon != null) ...[
                  Icon(icon, color: Colors.white, size: 20),
                  const SizedBox(width: 10),
                ],
                Text(label, style: AppTextStyles.button.copyWith(color: Colors.white)),
              ],
            ],
          ),
        ),
      ),
    );

    return fullWidth ? SizedBox(width: double.infinity, child: button) : button;
  }
}