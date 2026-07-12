/// A comprehensive set of English stop words to filter out during
/// keyword extraction.
///
/// These are common words that carry no meaningful signal for ATS
/// matching (articles, prepositions, pronouns, conjunctions, etc.).
///
/// Used by [KeywordExtractor] to remove noise before comparing
/// resume keywords against job description keywords.
///
/// Total: ~175 words.
const Set<String> stopWords = {
  // ── Articles ────────────────────────────────────────────
  'a', 'an', 'the',

  // ── Pronouns ────────────────────────────────────────────
  'i', 'me', 'my', 'myself', 'we', 'our', 'ours', 'ourselves',
  'you', 'your', 'yours', 'yourself', 'yourselves',
  'he', 'him', 'his', 'himself',
  'she', 'her', 'hers', 'herself',
  'it', 'its', 'itself',
  'they', 'them', 'their', 'theirs', 'themselves',

  // ── Verbs (common / auxiliary) ──────────────────────────
  'am', 'is', 'are', 'was', 'were',
  'be', 'been', 'being',
  'have', 'has', 'had', 'having',
  'do', 'does', 'did', 'doing',
  'will', 'would', 'shall', 'should',
  'can', 'could', 'may', 'might', 'must',
  'need', 'ought',

  // ── Prepositions ────────────────────────────────────────
  'about', 'above', 'across', 'after', 'against', 'along',
  'among', 'around', 'at', 'before', 'behind', 'below',
  'beneath', 'beside', 'between', 'beyond', 'by',
  'down', 'during', 'except', 'for', 'from',
  'in', 'inside', 'into', 'near',
  'of', 'off', 'on', 'onto', 'out', 'outside', 'over',
  'past', 'through', 'throughout', 'to', 'toward', 'towards',
  'under', 'underneath', 'until', 'up', 'upon', 'with', 'within', 'without',

  // ── Conjunctions ────────────────────────────────────────
  'and', 'but', 'or', 'nor', 'so', 'yet',
  'both', 'either', 'neither',
  'not', 'only',
  'although', 'because', 'since', 'unless', 'while', 'whereas',

  // ── Determiners / Quantifiers ───────────────────────────
  'this', 'that', 'these', 'those',
  'each', 'every', 'all', 'any', 'few', 'more', 'most',
  'other', 'some', 'such', 'no',
  'many', 'much', 'several',

  // ── Adverbs (common filler) ─────────────────────────────
  'also', 'just', 'very', 'really', 'quite',
  'already', 'always', 'never', 'often', 'sometimes',
  'here', 'there', 'where', 'when', 'how', 'why', 'what', 'which', 'who', 'whom',
  'now', 'then', 'once', 'again',
  'further', 'too', 'well',

  // ── Other common filler ─────────────────────────────────
  'than', 'same', 'own',
  'get', 'got', 'getting',
  'make', 'made', 'making',
  'know', 'known',
  'like', 'want', 'use', 'used', 'using',
  'work', 'worked', 'working',
  'etc', 'eg', 'ie',

  // ── Resume-specific noise ───────────────────────────────
  'experience', 'experienced', 'responsible', 'responsibilities',
  'role', 'position', 'job', 'company', 'team',
  'including', 'include', 'includes',
  'required', 'requirements', 'preferred',
  'ability', 'able', 'skills', 'skill',
  'strong', 'excellent', 'good', 'great',
  'years', 'year', 'months', 'month',
  'new', 'current', 'previous',
  'ensure', 'provide', 'support', 'develop', 'create',
  'manage', 'lead', 'build', 'implement',
};
