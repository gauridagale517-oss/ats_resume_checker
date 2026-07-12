import 'package:flutter/material.dart';

import '../models/keyword.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'common/section_header.dart';

/// Which flavor of keyword list this card renders.
///
/// Drives the color scheme, icon, and prefix symbol used per chip so
/// matched vs. missing is legible without relying on color alone.
enum KeywordCardVariant { matched, missing }

/// Displays a set of [Keyword]s as chips, grouped visually by whether
/// they're matched (present in both resume and JD) or missing
/// (in the JD but not the resume).
///
/// Technical skills are rendered with a filled chip; general keywords
/// with an outlined chip, so the 2× weighting they get in scoring is
/// visually legible too.
///
/// For long keyword lists, only the first [initialVisibleCount] chips
/// render until the user taps "Show more" — this keeps the initial
/// paint cheap on resumes with large keyword sets.
class KeywordCard extends StatefulWidget {
  /// Card heading, e.g. "Matched Keywords" or "Missing Keywords".
  final String title;

  /// The keywords to display.
  final List<Keyword> keywords;

  /// Whether this is a matched or missing list — controls styling.
  final KeywordCardVariant variant;

  /// How many chips to show before collapsing behind "Show more".
  final int initialVisibleCount;

  const KeywordCard({
    super.key,
    required this.title,
    required this.keywords,
    required this.variant,
    this.initialVisibleCount = 16,
  });

  @override
  State<KeywordCard> createState() => _KeywordCardState();
}

class _KeywordCardState extends State<KeywordCard> {
  bool _expanded = false;

  Color get _color =>
      widget.variant == KeywordCardVariant.matched ? AppColors.success : AppColors.error;

  String get _prefix => widget.variant == KeywordCardVariant.matched ? '✓ ' : '+ ';

  @override
  Widget build(BuildContext context) {
    final keywords = widget.keywords;
    final showToggle = keywords.length > widget.initialVisibleCount;
    final visible =
        _expanded ? keywords : keywords.take(widget.initialVisibleCount).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: '${widget.title} (${keywords.length})',
          icon: widget.variant == KeywordCardVariant.matched
              ? Icons.check_circle_outline_rounded
              : Icons.error_outline_rounded,
        ),
        const SizedBox(height: 16),
        if (keywords.isEmpty)
          Text(
            widget.variant == KeywordCardVariant.matched
                ? 'No keyword overlaps found yet.'
                : 'Nothing missing — great coverage!',
            style: AppTextStyles.bodySmall,
          )
        else
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: visible.map(_buildChip).toList(),
          ),
        if (showToggle) ...[
          const SizedBox(height: 12),
          TextButton(
            onPressed: () => setState(() => _expanded = !_expanded),
            child: Text(_expanded
                ? 'Show less'
                : 'Show ${keywords.length - widget.initialVisibleCount} more'),
          ),
        ],
      ],
    );
  }

  Widget _buildChip(Keyword keyword) {
    final isTechnical = keyword.isTechnical;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: isTechnical ? _color.withValues(alpha: 0.12) : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isTechnical ? Colors.transparent : _color.withValues(alpha: 0.35),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '$_prefix${keyword.word}',
            style: AppTextStyles.chip.copyWith(
              color: isTechnical ? _color : AppColors.textSecondary,
              fontWeight: isTechnical ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
          if (keyword.frequency > 1) ...[
            const SizedBox(width: 6),
            Text(
              '×${keyword.frequency}',
              style: AppTextStyles.caption.copyWith(
                color: isTechnical ? _color.withValues(alpha: 0.7) : AppColors.textHint,
              ),
            ),
          ],
        ],
      ),
    );
  }
}