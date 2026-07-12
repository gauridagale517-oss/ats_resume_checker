/// App-wide constants for the ATS Resume Checker.
///
/// Centralizes magic numbers and configuration values so they
/// can be adjusted in one place without hunting through the codebase.

class AppConstants {
  AppConstants._();

  // ── App Identity ────────────────────────────────────────
  static const String appName = 'ATS Resume Checker';
  static const String appTagline =
      'Optimize your resume for Applicant Tracking Systems';
  static const String appVersion = '1.0.0';
  static const String footerText =
      'Built for Assignment of Software Developer Trial';
  static const String copyright = '© 2026';

  // ── File Upload Constraints ─────────────────────────────
  /// Maximum allowed file size in bytes (5 MB).
  static const int maxFileSizeBytes = 5 * 1024 * 1024;

  /// Human-readable max file size label.
  static const String maxFileSizeLabel = '5 MB';

  /// Allowed file extensions for upload.
  static const List<String> allowedExtensions = ['pdf'];

  /// MIME types accepted by the file picker.
  static const List<String> allowedMimeTypes = ['application/pdf'];

  // ── ATS Engine Configuration ────────────────────────────
  /// Weight multiplier for technical/hard skill matches.
  static const double technicalWeight = 2.0;

  /// Weight multiplier for general/soft keyword matches.
  static const double generalWeight = 1.0;

  /// Maximum number of suggestions to show the user.
  static const int maxSuggestions = 10;

  /// Minimum keyword length to consider (filters out noise).
  static const int minKeywordLength = 2;

  // ── Score Thresholds ────────────────────────────────────
  /// Score >= this is "Excellent Match".
  static const double excellentThreshold = 90.0;

  /// Score >= this is "Good Match".
  static const double goodThreshold = 70.0;

  /// Score >= this is "Fair Match".
  static const double fairThreshold = 50.0;

  // ── Score Labels ────────────────────────────────────────
  static const String excellentLabel = 'Excellent Match';
  static const String goodLabel = 'Good Match';
  static const String fairLabel = 'Fair Match';
  static const String needsImprovementLabel = 'Needs Improvement';

  /// Returns the appropriate score label for a given percentage.
  static String scoreLabelFor(double score) {
    if (score >= excellentThreshold) return excellentLabel;
    if (score >= goodThreshold) return goodLabel;
    if (score >= fairThreshold) return fairLabel;
    return needsImprovementLabel;
  }

  // ── UI Constants ────────────────────────────────────────
  /// Maximum content width for centered layouts.
  static const double maxContentWidth = 1200.0;

  /// Standard card border radius.
  static const double cardBorderRadius = 16.0;

  /// Standard section padding.
  static const double sectionPadding = 24.0;

  /// Hero section height on desktop.
  static const double heroHeightDesktop = 320.0;

  /// Hero section height on mobile.
  static const double heroHeightMobile = 240.0;

  // ── Animation Durations ─────────────────────────────────
  /// Default entrance animation duration.
  static const Duration animationDuration = Duration(milliseconds: 600);

  /// Stagger delay between animated elements.
  static const Duration staggerDelay = Duration(milliseconds: 100);

  /// Loading overlay minimum display time (prevents flash).
  static const Duration minLoadingDuration = Duration(milliseconds: 800);
}
