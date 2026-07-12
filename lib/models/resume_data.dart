/// Holds the extracted data from an uploaded resume file.
///
/// Created by [ResumeParser] after successfully reading and extracting
/// text from a PDF (or future DOCX) file. This model carries both the
/// raw extracted text and file metadata for display and validation.
///
/// Example:
/// ```dart
/// final resume = ResumeData(
///   rawText: 'John Doe\nSoftware Engineer\nPython, React, SQL...',
///   fileName: 'john_doe_resume.pdf',
///   fileSize: 245760, // bytes
///   pageCount: 2,
/// );
/// ```
class ResumeData {
  /// The full raw text extracted from the resume file.
  ///
  /// This text has been extracted page-by-page and concatenated.
  /// It has NOT been normalized yet — normalization happens in
  /// [KeywordExtractor].
  final String rawText;

  /// The original file name as uploaded by the user.
  final String fileName;

  /// The file size in bytes.
  final int fileSize;

  /// The number of pages in the PDF.
  /// `null` for non-PDF formats.
  final int? pageCount;

  /// The file extension (e.g., 'pdf', 'docx').
  final String fileExtension;

  const ResumeData({
    required this.rawText,
    required this.fileName,
    required this.fileSize,
    this.pageCount,
    this.fileExtension = 'pdf',
  });

  /// Returns `true` if the extracted text is empty or whitespace-only.
  bool get isEmpty => rawText.trim().isEmpty;

  /// Returns `true` if meaningful text was extracted.
  bool get hasContent => !isEmpty;

  /// File size formatted as a human-readable string.
  ///
  /// Examples: `"245 KB"`, `"1.2 MB"`, `"512 B"`
  String get formattedFileSize {
    if (fileSize < 1024) return '$fileSize B';
    if (fileSize < 1024 * 1024) {
      return '${(fileSize / 1024).toStringAsFixed(1)} KB';
    }
    return '${(fileSize / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  /// Approximate word count of the extracted text.
  int get wordCount =>
      rawText.trim().isEmpty ? 0 : rawText.trim().split(RegExp(r'\s+')).length;

  /// Creates a copy of this resume data with updated fields.
  ResumeData copyWith({
    String? rawText,
    String? fileName,
    int? fileSize,
    int? pageCount,
    String? fileExtension,
  }) {
    return ResumeData(
      rawText: rawText ?? this.rawText,
      fileName: fileName ?? this.fileName,
      fileSize: fileSize ?? this.fileSize,
      pageCount: pageCount ?? this.pageCount,
      fileExtension: fileExtension ?? this.fileExtension,
    );
  }

  @override
  String toString() =>
      'ResumeData(file: $fileName, size: $formattedFileSize, pages: $pageCount, words: $wordCount)';
}
