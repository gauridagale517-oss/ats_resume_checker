import 'package:file_picker/file_picker.dart';

import '../models/resume_data.dart';
import 'file_validator.dart';
import 'pdf_service.dart';

/// Thrown when a resume file can't be validated or parsed.
///
/// [message] is written to be shown to the user directly (e.g. inside
/// `UploadArea.errorMessage`) — keep it short and non-technical.
class ResumeParseException implements Exception {
  final String message;
  const ResumeParseException(this.message);

  @override
  String toString() => message;
}

/// High-level orchestrator that turns a picked [PlatformFile] into a
/// ready-to-analyze [ResumeData].
///
/// Pipeline: [FileValidator] → [PdfService] → [ResumeData].
/// This is the only entry point the UI layer should call — it hides
/// the validation + extraction plumbing behind one method and one
/// exception type.
///
/// Example:
/// ```dart
/// try {
///   final resume = await ResumeParser.parse(pickedFile);
///   setState(() => _resumeData = resume);
/// } on ResumeParseException catch (e) {
///   setState(() => _uploadError = e.message);
/// }
/// ```
class ResumeParser {
  ResumeParser._();

  static Future<ResumeData> parse(PlatformFile file) async {
    final validation = FileValidator.validate(file);
    if (!validation.isValid) {
      throw ResumeParseException(validation.errorMessage!);
    }

    final PdfExtractionResult extraction;
    try {
      extraction = await PdfService.extractText(file.bytes!);
    } catch (_) {
      throw const ResumeParseException(
        'Could not read this PDF — it may be corrupted or password-protected',
      );
    }

    if (extraction.text.trim().isEmpty) {
      throw const ResumeParseException(
        'No readable text found in this PDF — it may be a scanned image. '
        'Try exporting a text-based PDF instead.',
      );
    }

    return ResumeData(
      rawText: extraction.text,
      fileName: file.name,
      fileSize: file.size,
      pageCount: extraction.pageCount,
      fileExtension: (file.extension ?? 'pdf').toLowerCase(),
    );
  }
}