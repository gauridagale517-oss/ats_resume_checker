import 'dart:typed_data';

import 'package:syncfusion_flutter_pdf/pdf.dart';

/// Raw output of a PDF text extraction pass.
class PdfExtractionResult {
  /// Concatenated text from every page, in order.
  final String text;

  /// Number of pages in the document.
  final int pageCount;

  const PdfExtractionResult({required this.text, required this.pageCount});
}

/// Thin wrapper around `syncfusion_flutter_pdf` for reading PDF bytes
/// and pulling out plain text.
///
/// This is intentionally low-level — it knows nothing about resumes,
/// validation, or ATS scoring. [ResumeParser] is the orchestrator that
/// combines this with [FileValidator] to produce a [ResumeData].
///
/// Requires a Syncfusion Community License key to be registered once
/// at app startup (see `main.dart`) — this class does not register it.
class PdfService {
  PdfService._();

  /// Extracts all text from the PDF represented by [bytes], page by
  /// page, and returns it concatenated with a page count.
  ///
  /// Throws a [FormatException] if the document cannot be opened
  /// (corrupt, encrypted with an unsupported scheme, etc). Callers
  /// should catch this and surface a friendly message — see
  /// [ResumeParser.parse].
  static Future<PdfExtractionResult> extractText(Uint8List bytes) async {
    late final PdfDocument document;
    try {
      document = PdfDocument(inputBytes: bytes);
    } catch (e) {
      throw FormatException('Unable to open PDF: $e');
    }

    try {
      final pageCount = document.pages.count;
      final extractor = PdfTextExtractor(document);
      final buffer = StringBuffer();

      for (var i = 0; i < pageCount; i++) {
        final pageText = extractor.extractText(startPageIndex: i, endPageIndex: i);
        buffer.writeln(pageText);
      }

      return PdfExtractionResult(text: buffer.toString(), pageCount: pageCount);
    } finally {
      document.dispose();
    }
  }
}