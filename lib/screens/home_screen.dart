import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import '../models/analysis_result.dart';
import '../models/resume_data.dart';
import '../services/ats_engine.dart';
import '../services/resume_parser.dart';
import '../theme/app_text_styles.dart';
import '../utils/constants.dart';
import '../utils/responsive.dart';
import '../widgets/analyze_button.dart';
import '../widgets/common/animated_card.dart';
import '../widgets/common/section_header.dart';
import '../widgets/hero_section.dart';
import '../widgets/jd_input.dart';
import '../widgets/keyword_card.dart';
import '../widgets/loading_overlay.dart';
import '../widgets/reset_button.dart';
import '../widgets/score_card.dart';
import '../widgets/suggestion_card.dart';
import '../widgets/upload_area.dart';

/// Main screen of the ATS Resume Checker.
///
/// Owns all app state and wires together upload → parse → analyze →
/// display, using [ResumeParser] and [ATSEngine] as the only services
/// it talks to directly.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _jdController = TextEditingController();

  ResumeData? _resumeData;
  String? _uploadError;
  bool _isParsingFile = false;

  AnalysisResult? _result;
  bool _isAnalyzing = false;

  bool get _canAnalyze =>
      _resumeData != null &&
      _jdController.text.trim().length >= 50 &&
      !_isAnalyzing &&
      !_isParsingFile;

  @override
  void initState() {
    super.initState();
    // Rebuild so the Analyze button enables/disables as the user types.
    _jdController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _jdController.dispose();
    super.dispose();
  }

  Future<void> _onFileSelected(PlatformFile file) async {
    setState(() {
      _isParsingFile = true;
      _uploadError = null;
      _resumeData = null;
    });

    try {
      final resume = await ResumeParser.parse(file);
      if (!mounted) return;
      setState(() => _resumeData = resume);
    } on ResumeParseException catch (e) {
      if (!mounted) return;
      setState(() => _uploadError = e.message);
    } finally {
      if (mounted) setState(() => _isParsingFile = false);
    }
  }

  void _onFileRemoved() {
    setState(() {
      _resumeData = null;
      _uploadError = null;
    });
  }

  Future<void> _runAnalysis() async {
    if (_resumeData == null) return;

    setState(() => _isAnalyzing = true);

    // Keep the overlay up for a minimum stretch so it never flashes
    // for large/instant resumes — the calculation itself is cheap.
    final minDelay = Future<void>.delayed(AppConstants.minLoadingDuration);
    final result = ATSEngine.analyze(
      resumeText: _resumeData!.rawText,
      jobDescriptionText: _jdController.text,
    );
    await minDelay;

    if (!mounted) return;
    setState(() {
      _result = result;
      _isAnalyzing = false;
    });
  }

  void _reset() {
    setState(() {
      _resumeData = null;
      _uploadError = null;
      _result = null;
      _jdController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const HeroSection(),
                Center(
                  child: ConstrainedBox(
                    constraints:
                        const BoxConstraints(maxWidth: AppConstants.maxContentWidth),
                    child: Padding(
                      padding: Responsive.sectionPadding(context),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const SectionHeader(
                            title: 'Upload & Compare',
                            subtitle:
                                'Add your resume and the job description you\'re targeting',
                            icon: Icons.compare_arrows_rounded,
                          ),
                          const SizedBox(height: 24),
                          _buildInputSection(context),
                          const SizedBox(height: 32),
                          Center(
                            child: AnalyzeButton(
                              isReady: _canAnalyze,
                              isLoading: _isAnalyzing,
                              onPressed: _runAnalysis,
                            ),
                          ),
                          if (_result != null) ...[
                            const SizedBox(height: 48),
                            const SectionHeader(
                              title: 'Analysis Results',
                              icon: Icons.insights_rounded,
                            ),
                            const SizedBox(height: 24),
                            _buildResults(context, _result!),
                            const SizedBox(height: 24),
                            Center(child: ResetButton(onPressed: _reset)),
                          ],
                          const SizedBox(height: 40),
                          _buildFooter(),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (_isAnalyzing) const LoadingOverlay(),
        ],
      ),
    );
  }

  Widget _buildInputSection(BuildContext context) {
    final upload = UploadArea(
      onFileSelected: _onFileSelected,
      onFileRemoved: _onFileRemoved,
      selectedFileName: _resumeData?.fileName,
      selectedFileSize: _resumeData?.fileSize,
      errorMessage: _uploadError,
    );
    final jd = JdInput(controller: _jdController);

    if (Responsive.isMobile(context)) {
      return Column(
        children: [upload, const SizedBox(height: 20), jd],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: upload),
        const SizedBox(width: 24),
        Expanded(child: jd),
      ],
    );
  }

  Widget _buildResults(BuildContext context, AnalysisResult result) {
    final scoreCard = AnimatedCard(
      child: ScoreCard(result: result),
    );
    final matchedCard = AnimatedCard(
      delay: const Duration(milliseconds: 100),
      child: KeywordCard(
        title: 'Matched Keywords',
        keywords: result.matchedKeywords,
        variant: KeywordCardVariant.matched,
      ),
    );
    final missingCard = AnimatedCard(
      delay: const Duration(milliseconds: 200),
      child: KeywordCard(
        title: 'Missing Keywords',
        keywords: result.missingKeywords,
        variant: KeywordCardVariant.missing,
      ),
    );
    final suggestionCard = AnimatedCard(
      delay: const Duration(milliseconds: 300),
      child: SuggestionCard(suggestions: result.suggestions),
    );

    if (Responsive.isMobile(context)) {
      return Column(
        children: [
          scoreCard,
          const SizedBox(height: 16),
          matchedCard,
          const SizedBox(height: 16),
          missingCard,
          const SizedBox(height: 16),
          suggestionCard,
        ],
      );
    }

    // Tablet & desktop: 2×2 grid — Score + Matched, then Missing + Suggestions.
    final spacing = Responsive.gridSpacing(context);
    return Column(
      children: [
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: scoreCard),
              SizedBox(width: spacing),
              Expanded(child: matchedCard),
            ],
          ),
        ),
        SizedBox(height: spacing),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: missingCard),
              SizedBox(width: spacing),
              Expanded(child: suggestionCard),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFooter() {
    return Center(
      child: Text(
        '${AppConstants.footerText} · ${AppConstants.copyright}',
        textAlign: TextAlign.center,
        style: AppTextStyles.caption,
      ),
    );
  }
}