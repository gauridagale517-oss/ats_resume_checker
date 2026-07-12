import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:syncfusion_flutter_core/core.dart';

import 'screens/home_screen.dart';
import 'theme/app_theme.dart';

/// Entry point for the ATS Resume Keyword Checker.
///
/// This is a single-page Flutter Web application that runs entirely
/// in the browser with no backend dependency.
void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Registers the free Syncfusion Community License so
  // `syncfusion_flutter_pdf` runs without a watermark/console warning.
  // Get a key at https://www.syncfusion.com/products/communitylicense
  // and replace the placeholder below before shipping to production.
  SyncfusionLicense.registerLicense('YOUR_SYNCFUSION_COMMUNITY_LICENSE_KEY');

  runApp(const ATSResumeCheckerApp());
}

/// Root widget of the ATS Resume Checker application.
///
/// Configures the [MaterialApp] with:
/// - Premium light theme via [AppTheme.lightTheme]
/// - SEO-friendly title
/// - Debug banner disabled
/// - Scroll behavior optimized for web (mouse drag + touch)
class ATSResumeCheckerApp extends StatelessWidget {
  const ATSResumeCheckerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // ── App Identity ─────────────────────────────────────
      title: 'ATS Resume Checker — Optimize Your Resume',
      debugShowCheckedModeBanner: false,

      // ── Theme ────────────────────────────────────────────
      theme: AppTheme.lightTheme,

      // ── Scroll Behavior (Web-optimized) ──────────────────
      scrollBehavior: const _WebScrollBehavior(),

      // ── Root Screen ──────────────────────────────────────
      home: const HomeScreen(),
    );
  }
}

/// Custom scroll behavior that enables drag scrolling on all platforms.
///
/// By default, Flutter Web only responds to scroll wheel events.
/// This allows touch-drag and mouse-drag scrolling on desktop browsers,
/// making the app feel native on all devices.
class _WebScrollBehavior extends ScrollBehavior {
  const _WebScrollBehavior();

  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
        PointerDeviceKind.stylus,
        PointerDeviceKind.trackpad,
      };

  @override
  ScrollPhysics getScrollPhysics(BuildContext context) {
    return const BouncingScrollPhysics(
      parent: AlwaysScrollableScrollPhysics(),
    );
  }
}