import 'package:dotted_border/dotted_border.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../utils/constants.dart';

/// Drag & drop (and click-to-browse) file upload zone for the resume PDF.
///
/// Three visual states:
/// - **Empty** — dashed border, upload icon, instructions
/// - **Hovering** (drag-over) — highlighted border/background
/// - **File selected** — shows file name, size, and a remove (X) button
///
/// The actual bytes/validation are left to the caller — this widget only
/// surfaces the picked [PlatformFile] via [onFileSelected]. Pass the
/// currently-selected file back in via [selectedFileName]/[selectedFileSize]
/// so the widget can render the "file selected" state after a rebuild.
class UploadArea extends StatefulWidget {
  /// Called with the picked file once the user selects one.
  final ValueChanged<PlatformFile> onFileSelected;

  /// Called when the user removes the currently-selected file.
  final VoidCallback onFileRemoved;

  /// Name of the currently-selected file, if any.
  final String? selectedFileName;

  /// Size (bytes) of the currently-selected file, if any.
  final int? selectedFileSize;

  /// Optional error message to display (e.g. "File too large", from
  /// `file_validator`). When non-null, the zone renders in an error state.
  final String? errorMessage;

  const UploadArea({
    super.key,
    required this.onFileSelected,
    required this.onFileRemoved,
    this.selectedFileName,
    this.selectedFileSize,
    this.errorMessage,
  });

  @override
  State<UploadArea> createState() => _UploadAreaState();
}

class _UploadAreaState extends State<UploadArea> {
  bool _isHovering = false;
  bool _isPicking = false;

  Future<void> _pickFile() async {
    if (_isPicking) return;
    setState(() => _isPicking = true);
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: AppConstants.allowedExtensions,
        withData: true,
      );
      if (result != null && result.files.isNotEmpty) {
        widget.onFileSelected(result.files.first);
      }
    } finally {
      if (mounted) setState(() => _isPicking = false);
    }
  }

  String _formatBytes(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  @override
  Widget build(BuildContext context) {
    final hasFile = widget.selectedFileName != null;
    final hasError = widget.errorMessage != null;

    if (hasFile) return _buildFileSelected();

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: _pickFile,
        child: DottedBorder(
          color: hasError
              ? AppColors.error
              : (_isHovering ? AppColors.primary : AppColors.border),
          strokeWidth: 1.6,
          dashPattern: const [8, 6],
          borderType: BorderType.RRect,
          radius: const Radius.circular(16),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: double.infinity,
            height: 220,
            decoration: BoxDecoration(
              color: hasError
                  ? AppColors.errorLight.withValues(alpha: 0.4)
                  : (_isHovering
                      ? AppColors.primary.withValues(alpha: 0.04)
                      : AppColors.surfaceVariant),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: _isPicking
                      ? const Padding(
                          padding: EdgeInsets.all(16),
                          child: CircularProgressIndicator(strokeWidth: 2.4),
                        )
                      : Icon(
                          hasError
                              ? Icons.error_outline_rounded
                              : Icons.cloud_upload_outlined,
                          color: hasError ? AppColors.error : AppColors.primary,
                          size: 28,
                        ),
                ),
                const SizedBox(height: 16),
                Text(
                  hasError ? widget.errorMessage! : 'Drop your resume here',
                  style: AppTextStyles.labelLarge.copyWith(
                    color: hasError ? AppColors.error : AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  hasError
                      ? 'Try a different file'
                      : 'or click to browse · PDF, up to ${AppConstants.maxFileSizeLabel}',
                  style: AppTextStyles.bodySmall,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFileSelected() {
    return Container(
      width: double.infinity,
      height: 220,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.successLight.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.success.withValues(alpha: 0.4)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: const BoxDecoration(
              color: AppColors.success,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.check_rounded, color: Colors.white, size: 28),
          ),
          const SizedBox(height: 16),
          Text(
            widget.selectedFileName ?? '',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: AppTextStyles.labelLarge,
          ),
          const SizedBox(height: 4),
          if (widget.selectedFileSize != null)
            Text(
              _formatBytes(widget.selectedFileSize!),
              style: AppTextStyles.bodySmall,
            ),
          const SizedBox(height: 12),
          TextButton.icon(
            onPressed: widget.onFileRemoved,
            icon: const Icon(Icons.close_rounded, size: 16),
            label: const Text('Remove'),
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
          ),
        ],
      ),
    );
  }
}