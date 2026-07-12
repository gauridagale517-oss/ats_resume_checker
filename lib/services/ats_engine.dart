import '../models/analysis_result.dart';
import '../models/keyword.dart';
import '../utils/constants.dart';
import 'keyword_extractor.dart';

/// Compares resume text against a job description and produces a
/// weighted ATS match [AnalysisResult].
///
/// This is the final stage of the pipeline:
/// `resume text + JD text → KeywordExtractor → ATSEngine → AnalysisResult`.
///
/// Scoring formula (technical skills weighted 2×):
/// ```
/// score = (matchedTechnical × 2 + matchedGeneral)
///         / (jdTechnical × 2 + jdGeneral) × 100
/// ```
class ATSEngine {
  ATSEngine._();

  /// Runs the full comparison and returns a complete [AnalysisResult].
  static AnalysisResult analyze({
    required String resumeText,
    required String jobDescriptionText,
  }) {
    final resumeKeywords = KeywordExtractor.extract(resumeText);
    final jdKeywords = KeywordExtractor.extract(jobDescriptionText);

    final resumeWords = resumeKeywords.map((k) => k.word).toSet();

    final matched = <Keyword>[];
    final missing = <Keyword>[];
    for (final jdKeyword in jdKeywords) {
      if (resumeWords.contains(jdKeyword.word)) {
        matched.add(jdKeyword);
      } else {
        missing.add(jdKeyword);
      }
    }

    // Most-frequent-first reads better in the UI and is required for
    // suggestion prioritization below.
    matched.sort((a, b) => b.frequency.compareTo(a.frequency));
    missing.sort((a, b) => b.frequency.compareTo(a.frequency));

    final matchedTechnical = matched.where((k) => k.isTechnical).length;
    final matchedGeneral = matched.where((k) => k.isGeneral).length;
    final jdTechnical = jdKeywords.where((k) => k.isTechnical).length;
    final jdGeneral = jdKeywords.where((k) => k.isGeneral).length;

    final numerator = matchedTechnical * AppConstants.technicalWeight +
        matchedGeneral * AppConstants.generalWeight;
    final denominator = jdTechnical * AppConstants.technicalWeight +
        jdGeneral * AppConstants.generalWeight;

    final score = denominator == 0
        ? 0.0
        : ((numerator / denominator) * 100).clamp(0.0, 100.0);

    return AnalysisResult(
      score: score,
      scoreLabel: AppConstants.scoreLabelFor(score),
      matchedKeywords: matched,
      missingKeywords: missing,
      suggestions: _generateSuggestions(missing),
      totalJdKeywords: jdKeywords.length,
      totalResumeKeywords: resumeKeywords.length,
    );
  }

  /// Builds prioritized, human-readable suggestions from the missing
  /// keyword set.
  ///
  /// Priority is driven by JD frequency: 3+ mentions → high, 2 → medium,
  /// 1 → low. Capped at [AppConstants.maxSuggestions], already sorted
  /// by frequency descending (highest-impact first).
  static List<Suggestion> _generateSuggestions(List<Keyword> missing) {
    final top = missing.take(AppConstants.maxSuggestions);

    return top.map((keyword) {
      final priority = keyword.frequency >= 3
          ? SuggestionPriority.high
          : keyword.frequency == 2
              ? SuggestionPriority.medium
              : SuggestionPriority.low;

      final message = keyword.isTechnical
          ? 'Add "${keyword.word}" to your skills section — mentioned '
              '${keyword.frequency}× in the job description'
          : 'Consider incorporating "${keyword.word}" — it aligns with '
              'the role requirements';

      return Suggestion(
        keyword: keyword.word,
        message: message,
        priority: priority,
        isTechnical: keyword.isTechnical,
      );
    }).toList();
  }
}