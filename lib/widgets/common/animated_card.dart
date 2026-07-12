import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../theme/app_colors.dart';
import '../../utils/constants.dart';

/// Base card used across the app for consistent surface styling and
/// a staggered fade + slide entrance animation.
///
/// Wrap any result/section content in this to get the standard card
/// chrome (white surface, border, soft shadow, rounded corners) plus
/// a subtle entrance animation. Pass [delay] to stagger multiple
/// cards appearing one after another.
///
/// Example:
/// ```dart
/// AnimatedCard(
///   delay: const Duration(milliseconds: 100),
///   child: ScoreCard(result: result),
/// )
/// ```
class AnimatedCard extends StatelessWidget {
  /// Content rendered inside the card.
  final Widget child;

  /// Delay before this card's entrance animation begins.
  ///
  /// Use increasing values (e.g. 0ms, 100ms, 200ms, 300ms) across a
  /// list of sibling cards to create a staggered reveal.
  final Duration delay;

  /// Inner padding. Defaults to 24px on all sides.
  final EdgeInsetsGeometry padding;

  /// Whether to animate at all. Set to `false` when re-rendering an
  /// already-visible card (e.g. after a rebuild) to avoid re-triggering
  /// the entrance animation.
  final bool animate;

  const AnimatedCard({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.padding = const EdgeInsets.all(24),
    this.animate = true,
  });

  @override
  Widget build(BuildContext context) {
    final card = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppConstants.cardBorderRadius),
        border: Border.all(color: AppColors.border, width: 1),
        boxShadow: AppColors.cardShadow,
      ),
      child: child,
    );

    if (!animate) return card;

    return card
        .animate(delay: delay)
        .fadeIn(duration: AppConstants.animationDuration)
        .slideY(
          begin: 0.08,
          end: 0,
          duration: AppConstants.animationDuration,
          curve: Curves.easeOutCubic,
        );
  }
}