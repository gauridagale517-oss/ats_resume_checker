import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// Multiline text input for pasting the target job description.
///
/// Shows a live character count and a subtle focus highlight. The
/// analyze button upstream should gate on this being non-empty.
class JdInput extends StatefulWidget {
  /// Controller holding the job description text.
  final TextEditingController controller;

  /// Optional minimum character count below which a hint is shown.
  final int minChars;

  const JdInput({
    super.key,
    required this.controller,
    this.minChars = 50,
  });

  @override
  State<JdInput> createState() => _JdInputState();
}

class _JdInputState extends State<JdInput> {
  final FocusNode _focusNode = FocusNode();
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() => setState(() => _isFocused = _focusNode.hasFocus));
    widget.controller.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final charCount = widget.controller.text.length;
    final tooShort = charCount > 0 && charCount < widget.minChars;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 220,
          decoration: BoxDecoration(
            color: AppColors.surfaceVariant,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: _isFocused ? AppColors.primary : AppColors.border,
              width: _isFocused ? 2 : 1,
            ),
          ),
          padding: const EdgeInsets.all(16),
          child: TextField(
            controller: widget.controller,
            focusNode: _focusNode,
            maxLines: null,
            expands: true,
            textAlignVertical: TextAlignVertical.top,
            style: AppTextStyles.bodyMedium,
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText:
                  'Paste the job description here…\n\nInclude the full listing — required skills, responsibilities, and qualifications — for the most accurate match.',
              hintStyle: AppTextStyles.bodySmall.copyWith(color: AppColors.textHint),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            if (tooShort)
              Text(
                'Add a bit more detail for a reliable score',
                style: AppTextStyles.caption.copyWith(color: AppColors.warning),
              )
            else
              const SizedBox.shrink(),
            Text(
              '$charCount characters',
              style: AppTextStyles.caption,
            ),
          ],
        ),
      ],
    );
  }
}