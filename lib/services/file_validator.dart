import 'package:file_picker/file_picker.dart';

import '../utils/constants.dart';

/// Result of validating an uploaded file.
///
/// Use [FileValidationResult.valid] for a pass, or
/// [FileValidationResult.invalid] with a user-facing message for a
/// failure. `UploadArea.errorMessage` expects exactly the string
/// stored here.
class FileValidationResult {
  /// Whether the file passed all checks.
  final bool isValid;

  /// User-facing explanation when [isValid] is false. `null` when valid.
  final String? errorMessage;

  const FileValidationResult._(this.isValid, this.errorMessage);

  /// A passing validation result.
  const FileValidationResult.valid() : this._(true, null);

  /// A failing validation result with a reason to show the user.
  const FileValidationResult.invalid(String message) : this._(false, message);
}

/// Validates a picked file before it's handed to [ResumeParser].
///
/// Checks (in order, first failure wins):
/// 1. Extension is in [AppConstants.allowedExtensions]
/// 2. Size is within [AppConstants.maxFileSizeBytes]
/// 3. Bytes were actually loaded (not empty/null)
/// 4. File starts with the `%PDF` magic header (catches renamed
///    non-PDF files and many corrupt uploads before we spend time
///    attempting a full text extraction)
class FileValidator {
  FileValidator._();

  static FileValidationResult validate(PlatformFile file) {
    final extension = (file.extension ?? '').toLowerCase();
    if (!AppConstants.allowedExtensions.contains(extension)) {
      return const FileValidationResult.invalid(
        'Only PDF files are supported right now',
      );
    }

    if (file.size > AppConstants.maxFileSizeBytes) {
      return FileValidationResult.invalid(
        'File exceeds the ${AppConstants.maxFileSizeLabel} limit',
      );
    }

    if (file.size == 0) {
      return const FileValidationResult.invalid(
        'This file appears to be empty',
      );
    }

    final bytes = file.bytes;
    if (bytes == null || bytes.isEmpty) {
      return const FileValidationResult.invalid(
        'Could not read this file — try selecting it again',
      );
    }

    if (!_hasPdfSignature(bytes)) {
      return const FileValidationResult.invalid(
        'This doesn\'t look like a valid PDF file',
      );
    }

    return const FileValidationResult.valid();
  }

  /// Checks for the `%PDF` magic bytes at the start of the file.
  ///
  /// This is a cheap pre-check, not a full structural validation —
  /// [PdfService] will still surface a clearer error if the file is
  /// truncated, encrypted, or otherwise unreadable once we attempt
  /// full text extraction.
  static bool _hasPdfSignature(List<int> bytes) {
    if (bytes.length < 4) return false;
    const signature = [0x25, 0x50, 0x44, 0x46]; // %PDF
    for (var i = 0; i < 4; i++) {
      if (bytes[i] != signature[i]) return false;
    }
    return true;
  }
}