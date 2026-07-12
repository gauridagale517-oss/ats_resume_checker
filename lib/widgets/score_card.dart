import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';

import '../models/analysis_result.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'common/section_header.dart';

/// Displays the overall ATS match score as an animated circular gauge,
/// plus a compact breakdown of matched vs. missing keyword counts.
class ScoreCard extends StatelessWidget {
  /// The analysis result to visualize.
  final AnalysisResult result;

  const ScoreCard({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    final color = AppColors.scoreColor(result.score);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          title: 'ATS Score',
          icon: Icons.speed_rounded,
        ),
        const SizedBox(height: 20),
        Center(
          child: CircularPercentIndicator(
            radius: 90,
            lineWidth: 14,
            percent: (result.score.clamp(0, 100)) / 100,
            animation: true,
            animationDuration: 900,
            circularStrokeCap: CircularStrokeCap.round,
            backgroundColor: AppColors.surfaceVariant,
            progressColor: color,
            center: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${result.score.toStringAsFixed(0)}%',
                  style: AppTextStyles.scoreDisplay,
                ),
                const SizedBox(height: 4),
                Text(
                  result.scoreLabel,
                  style: AppTextStyles.scoreLabel.copyWith(color: color),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(
              child: _statTile(
                label: 'Matched',
                value: result.matchedCount,
                color: AppColors.success,
                icon: Icons.check_circle_outline_rounded,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _statTile(
                label: 'Missing',
                value: result.missingCount,
                color: AppColors.error,
                icon: Icons.remove_circle_outline_rounded,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _statTile({
    required String label,
    required int value,
    required Color color,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 6),
          Text('$value', style: AppTextStyles.h4.copyWith(color: color)),
          Text(label, style: AppTextStyles.caption),
        ],
      ),
    );
  }
}