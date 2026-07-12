import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';

/// A consistent title + optional subtitle used to introduce a section
/// of the page (e.g. "Upload Your Resume", "Analysis Results").
///
/// Example:
/// ```dart
/// SectionHeader(
///   title: 'Analysis Results',
///   subtitle: 'Here\'s how your resume stacks up against the job description',
///   icon: Icons.insights_outlined,
/// )
/// ```
class SectionHeader extends StatelessWidget {
  /// Main heading text.
  final String title;

  /// Optional supporting text shown below the title.
  final String? subtitle;

  /// Optional leading icon shown before the title.
  final IconData? icon;

  /// Text alignment for both title and subtitle. Defaults to left.
  final TextAlign align;

  const SectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.icon,
    this.align = TextAlign.left,
  });

  @override
  Widget build(BuildContext context) {
    final crossAxis = align == TextAlign.center
        ? CrossAxisAlignment.center
        : CrossAxisAlignment.start;

    return Column(
      crossAxisAlignment: crossAxis,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, color: AppColors.primary, size: 26),
              const SizedBox(width: 10),
            ],
            Flexible(
              child: Text(
                title,
                style: AppTextStyles.h3,
                textAlign: align,
              ),
            ),
          ],
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 6),
          Text(
            subtitle!,
            textAlign: align,
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ],
    );
  }
}