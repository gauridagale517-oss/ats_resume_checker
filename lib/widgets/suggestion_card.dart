import 'package:flutter/material.dart';

import '../models/analysis_result.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'common/section_header.dart';

/// Displays the list of actionable [Suggestion]s generated from missing
/// keywords, each tagged with a priority indicator (high/medium/low —
/// based on how often the keyword appears in the job description).
class SuggestionCard extends StatelessWidget {
  /// Suggestions to render, already sorted/limited by the ATS engine.
  final List<Suggestion> suggestions;

  const SuggestionCard({super.key, required this.suggestions});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          title: 'Suggestions',
          subtitle: 'Prioritized by how often each term appears in the listing',
          icon: Icons.lightbulb_outline_rounded,
        ),
        const SizedBox(height: 16),
        if (suggestions.isEmpty)
          Text(
            'Your resume already covers the job description well — nothing to add!',
            style: AppTextStyles.bodySmall,
          )
        else
          Column(
            children: [
              for (int i = 0; i < suggestions.length; i++) ...[
                _buildSuggestionRow(suggestions[i], i + 1),
                if (i != suggestions.length - 1) const SizedBox(height: 10),
              ],
            ],
          ),
      ],
    );
  }

  Widget _buildSuggestionRow(Suggestion suggestion, int index) {
    final color = _priorityColor(suggestion.priority);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(12),
        border: Border(left: BorderSide(color: color, width: 3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 26,
            height: 26,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Text(
              '$index',
              style: AppTextStyles.labelSmall.copyWith(color: color),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(suggestion.message, style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.textPrimary,
                )),
                const SizedBox(height: 4),
                Row(
                  children: [
                    _priorityBadge(suggestion.priority, color),
                    if (suggestion.isTechnical) ...[
                      const SizedBox(width: 6),
                      _technicalBadge(),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _priorityBadge(SuggestionPriority priority, Color color) {
    final label = switch (priority) {
      SuggestionPriority.high => 'High priority',
      SuggestionPriority.medium => 'Medium priority',
      SuggestionPriority.low => 'Low priority',
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(label, style: AppTextStyles.caption.copyWith(color: color)),
    );
  }

  Widget _technicalBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.info.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text('Technical', style: AppTextStyles.caption.copyWith(color: AppColors.info)),
    );
  }

  Color _priorityColor(SuggestionPriority priority) {
    switch (priority) {
      case SuggestionPriority.high:
        return AppColors.error;
      case SuggestionPriority.medium:
        return AppColors.warning;
      case SuggestionPriority.low:
        return AppColors.info;
    }
  }
}