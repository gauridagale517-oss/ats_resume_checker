import '../models/keyword.dart';
import '../utils/constants.dart';
import '../utils/stop_words.dart';
import '../utils/technical_skills.dart';

/// Turns raw resume/job-description text into a deduplicated list of
/// classified, frequency-counted [Keyword]s.
///
/// Pipeline (mirrors the plan's Text Processor):
/// 1. Lowercase
/// 2. Strip punctuation (keep hyphens, for terms like `ci-cd`)
/// 3. Tokenize on whitespace
/// 4. Merge adjacent word pairs that form a known multi-word skill
///    (e.g. `power bi`, `vs code`) into a single token
/// 5. Remove stop words and tokens shorter than
///    [AppConstants.minKeywordLength]
/// 6. Count frequency and classify each unique token as technical
///    (in [allTechnicalSkills]) or general
class KeywordExtractor {
  KeywordExtractor._();

  /// Extracts and classifies keywords from [rawText].
  ///
  /// Returned list is unique by word (matching [Keyword]'s equality),
  /// each carrying its frequency count in [rawText].
  static List<Keyword> extract(String rawText) {
    final tokens = _tokenize(rawText);
    final merged = _mergeKnownPhrases(tokens);
    final filtered = merged.where(_isMeaningful);

    final frequency = <String, int>{};
    for (final token in filtered) {
      frequency[token] = (frequency[token] ?? 0) + 1;
    }

    return frequency.entries
        .map((entry) => Keyword(
              word: entry.key,
              category: allTechnicalSkills.contains(entry.key)
                  ? KeywordCategory.technical
                  : KeywordCategory.general,
              frequency: entry.value,
            ))
        .toList();
  }

  /// Lowercases, strips punctuation (keeping hyphens), collapses
  /// whitespace, and splits into tokens. Numeric-only tokens are
  /// dropped since they carry no ATS signal on their own.
  static List<String> _tokenize(String text) {
    final normalized = text
        .toLowerCase()
        .replaceAll(RegExp(r"[^a-z0-9\-\s/]"), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();

    if (normalized.isEmpty) return const [];

    return normalized
        .split(' ')
        .where((t) => t.isNotEmpty && !RegExp(r'^[0-9\-]+$').hasMatch(t))
        .toList();
  }

  /// Looks for adjacent token pairs that, joined with no space, form a
  /// known technical skill (e.g. `power` + `bi` → `powerbi`, `vs` +
  /// `code` → `vscode`) and merges them into one token so they're
  /// scored as a single technical keyword instead of two stop-word-ish
  /// fragments.
  static List<String> _mergeKnownPhrases(List<String> tokens) {
    final merged = <String>[];
    var i = 0;
    while (i < tokens.length) {
      if (i + 1 < tokens.length) {
        final joined = '${tokens[i]}${tokens[i + 1]}';
        if (allTechnicalSkills.contains(joined)) {
          merged.add(joined);
          i += 2;
          continue;
        }
      }
      merged.add(tokens[i]);
      i += 1;
    }
    return merged;
  }

  static bool _isMeaningful(String token) {
    if (token.length < AppConstants.minKeywordLength) return false;
    if (stopWords.contains(token)) return false;
    return true;
  }
}