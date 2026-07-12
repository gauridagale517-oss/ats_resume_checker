import 'package:flutter/material.dart';

import 'common/gradient_button.dart';

/// Primary "Analyze Resume" call-to-action.
///
/// Thin, semantically-named wrapper around [GradientButton] so the
/// screen-level widget reads clearly (`AnalyzeButton(...)` vs a bare
/// `GradientButton(...)`), and so the icon/copy for this specific
/// action lives in one place.
class AnalyzeButton extends StatelessWidget {
  /// Whether a resume file and job description have both been provided.
  final bool isReady;

  /// Whether analysis is currently running.
  final bool isLoading;

  /// Called when the user taps the button while [isReady] and not loading.
  final VoidCallback onPressed;

  const AnalyzeButton({
    super.key,
    required this.isReady,
    required this.isLoading,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GradientButton(
      label: 'Analyze Resume',
      icon: Icons.search_rounded,
      isLoading: isLoading,
      onPressed: isReady ? onPressed : null,
    );
  }
}