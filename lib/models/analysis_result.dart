import 'keyword.dart';

/// The complete result of an ATS keyword analysis.
///
/// Produced by [ATSEngine.analyze] after comparing resume keywords
/// against job description keywords. Contains the score, keyword
/// breakdowns, and actionable improvement suggestions.
///
/// Example:
/// ```dart
/// final result = AnalysisResult(
///   score: 72.5,
///   scoreLabel: 'Good Match',
///   matchedKeywords: [...],
///   missingKeywords: [...],
///   suggestions: [...],
///   totalJdKeywords: 25,
///   totalResumeKeywords: 30,
/// );
/// ```
class AnalysisResult {
  /// The ATS match score as a percentage (0.0 – 100.0).
  ///
  /// Calculated using weighted keyword matching:
  /// `(matched_technical × 2 + matched_general) / (jd_technical × 2 + jd_general) × 100`
  final double score;

  /// Human-readable label for the score.
  ///
  /// Possible values:
  /// - "Excellent Match" (90–100%)
  /// - "Good Match" (70–89%)
  /// - "Fair Match" (50–69%)
  /// - "Needs Improvement" (< 50%)
  final String scoreLabel;

  /// Keywords found in BOTH the resume and the job description.
  final List<Keyword> matchedKeywords;

  /// Keywords found in the job description but NOT in the resume.
  final List<Keyword> missingKeywords;

  /// Actionable suggestions for the user to improve their ATS score.
  ///
  /// Generated from [missingKeywords], sorted by priority (frequency
  /// in JD descending). Limited to top 10.
  final List<Suggestion> suggestions;

  /// Total unique keywords extracted from the job description.
  final int totalJdKeywords;

  /// Total unique keywords extracted from the resume.
  final int totalResumeKeywords;

  const AnalysisResult({
    required this.score,
    required this.scoreLabel,
    required this.matchedKeywords,
    required this.missingKeywords,
    required this.suggestions,
    required this.totalJdKeywords,
    required this.totalResumeKeywords,
  });

  /// Number of keywords that matched between resume and JD.
  int get matchedCount => matchedKeywords.length;

  /// Number of JD keywords missing from the resume.
  int get missingCount => missingKeywords.length;

  /// Number of matched technical (hard) skills.
  int get matchedTechnicalCount =>
      matchedKeywords.where((k) => k.isTechnical).length;

  /// Number of missing technical (hard) skills.
  int get missingTechnicalCount =>
      missingKeywords.where((k) => k.isTechnical).length;

  /// Number of matched general (soft) keywords.
  int get matchedGeneralCount =>
      matchedKeywords.where((k) => k.isGeneral).length;

  /// Number of missing general (soft) keywords.
  int get missingGeneralCount =>
      missingKeywords.where((k) => k.isGeneral).length;

  /// Returns the score mapped to a tier for UI display.
  ScoreTier get tier {
    if (score >= 90) return ScoreTier.excellent;
    if (score >= 70) return ScoreTier.good;
    if (score >= 50) return ScoreTier.fair;
    return ScoreTier.needsImprovement;
  }

  /// Creates a "no result" placeholder when analysis hasn't run yet.
  static AnalysisResult empty() => const AnalysisResult(
        score: 0,
        scoreLabel: '',
        matchedKeywords: [],
        missingKeywords: [],
        suggestions: [],
        totalJdKeywords: 0,
        totalResumeKeywords: 0,
      );

  @override
  String toString() =>
      'AnalysisResult(score: ${score.toStringAsFixed(1)}%, '
      'matched: $matchedCount, missing: $missingCount, '
      'suggestions: ${suggestions.length})';
}

// ─────────────────────────────────────────────────────────────────
// Supporting types
// ─────────────────────────────────────────────────────────────────

/// An actionable improvement suggestion for the user.
///
/// Generated from missing keywords to help users optimize their resume.
class Suggestion {
  /// The missing keyword this suggestion addresses.
  final String keyword;

  /// A human-readable suggestion message.
  ///
  /// Example: `'Add "Docker" to your skills — mentioned 3× in the job description'`
  final String message;

  /// Priority level based on keyword frequency in the JD.
  final SuggestionPriority priority;

  /// Whether this suggestion targets a technical skill.
  final bool isTechnical;

  const Suggestion({
    required this.keyword,
    required this.message,
    required this.priority,
    this.isTechnical = false,
  });

  @override
  String toString() => 'Suggestion($keyword: $message)';
}

/// Priority levels for improvement suggestions.
///
/// Determined by how frequently the missing keyword appears in the JD:
/// - [high] → 3+ mentions
/// - [medium] → 2 mentions
/// - [low] → 1 mention
enum SuggestionPriority {
  /// The keyword appears 3+ times in the JD — critical to include.
  high,

  /// The keyword appears 2 times — recommended to include.
  medium,

  /// The keyword appears once — nice to have.
  low,
}

/// Score classification tier for UI display.
///
/// Each tier maps to a color and emoji in the score card:
/// - [excellent] → 🟢 Green
/// - [good] → 🟡 Lime
/// - [fair] → 🟠 Amber
/// - [needsImprovement] → 🔴 Red
enum ScoreTier {
  excellent,
  good,
  fair,
  needsImprovement,
}
