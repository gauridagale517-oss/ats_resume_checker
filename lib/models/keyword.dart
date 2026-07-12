/// Represents the category of a keyword extracted from text.
///
/// Keywords are classified to enable weighted scoring in the ATS engine:
/// - [technical] skills receive 2× weight (hard skills ATS systems prioritize)
/// - [general] keywords receive 1× weight (soft skills, industry terms)
enum KeywordCategory {
  /// Hard/technical skills: programming languages, frameworks, tools, etc.
  technical,

  /// General/soft keywords: industry terms, action verbs, qualifications.
  general,
}

/// A single keyword extracted from a resume or job description.
///
/// Each keyword stores:
/// - The normalized [word] (lowercase, punctuation-stripped)
/// - Its [category] (technical vs. general)
/// - Its [frequency] count in the source text
///
/// Example:
/// ```dart
/// final kw = Keyword(
///   word: 'python',
///   category: KeywordCategory.technical,
///   frequency: 3,
/// );
/// ```
class Keyword {
  /// The normalized keyword string (lowercase, no punctuation).
  final String word;

  /// Whether this keyword is a technical skill or a general term.
  final KeywordCategory category;

  /// How many times this keyword appears in the source text.
  final int frequency;

  const Keyword({
    required this.word,
    required this.category,
    this.frequency = 1,
  });

  /// Returns `true` if this is a technical/hard skill keyword.
  bool get isTechnical => category == KeywordCategory.technical;

  /// Returns `true` if this is a general/soft keyword.
  bool get isGeneral => category == KeywordCategory.general;

  /// Creates a copy of this keyword with updated fields.
  Keyword copyWith({
    String? word,
    KeywordCategory? category,
    int? frequency,
  }) {
    return Keyword(
      word: word ?? this.word,
      category: category ?? this.category,
      frequency: frequency ?? this.frequency,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Keyword &&
          runtimeType == other.runtimeType &&
          word == other.word;

  @override
  int get hashCode => word.hashCode;

  @override
  String toString() => 'Keyword(word: $word, category: $category, freq: $frequency)';
}
