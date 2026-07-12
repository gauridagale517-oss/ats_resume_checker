import 'package:flutter/material.dart';

/// Responsive breakpoint helpers for adaptive layouts.
///
/// Breakpoints follow a mobile-first approach:
/// - **Mobile**: < 768px
/// - **Tablet**: 768px – 1023px
/// - **Desktop**: ≥ 1024px
///
/// Usage:
/// ```dart
/// if (Responsive.isDesktop(context)) {
///   // Two-column layout
/// } else {
///   // Single-column layout
/// }
/// ```
///
/// Or use the [ResponsiveBuilder] widget for cleaner build methods.
class Responsive {
  Responsive._();

  // ── Breakpoints ─────────────────────────────────────────
  static const double mobileBreakpoint = 768.0;
  static const double tabletBreakpoint = 1024.0;

  // ── Query Helpers ───────────────────────────────────────

  /// Returns the current screen width.
  static double width(BuildContext context) =>
      MediaQuery.sizeOf(context).width;

  /// Returns `true` if screen width < 768px.
  static bool isMobile(BuildContext context) =>
      width(context) < mobileBreakpoint;

  /// Returns `true` if screen width is 768px – 1023px.
  static bool isTablet(BuildContext context) =>
      width(context) >= mobileBreakpoint && width(context) < tabletBreakpoint;

  /// Returns `true` if screen width ≥ 1024px.
  static bool isDesktop(BuildContext context) =>
      width(context) >= tabletBreakpoint;

  // ── Adaptive Values ─────────────────────────────────────

  /// Returns a value based on the current breakpoint.
  ///
  /// ```dart
  /// final columns = Responsive.value<int>(
  ///   context,
  ///   mobile: 1,
  ///   tablet: 2,
  ///   desktop: 4,
  /// );
  /// ```
  static T value<T>(
    BuildContext context, {
    required T mobile,
    T? tablet,
    T? desktop,
  }) {
    if (isDesktop(context)) return desktop ?? tablet ?? mobile;
    if (isTablet(context)) return tablet ?? mobile;
    return mobile;
  }

  /// Returns adaptive horizontal padding based on screen size.
  static EdgeInsets horizontalPadding(BuildContext context) {
    return EdgeInsets.symmetric(
      horizontal: value<double>(
        context,
        mobile: 16,
        tablet: 32,
        desktop: 48,
      ),
    );
  }

  /// Returns adaptive section padding (both horizontal and vertical).
  static EdgeInsets sectionPadding(BuildContext context) {
    return EdgeInsets.symmetric(
      horizontal: value<double>(
        context,
        mobile: 16,
        tablet: 32,
        desktop: 48,
      ),
      vertical: value<double>(
        context,
        mobile: 24,
        tablet: 32,
        desktop: 40,
      ),
    );
  }

  /// Returns the number of grid columns for result cards.
  static int resultGridColumns(BuildContext context) {
    return value<int>(context, mobile: 1, tablet: 2, desktop: 2);
  }

  /// Returns the grid cross-axis spacing.
  static double gridSpacing(BuildContext context) {
    return value<double>(context, mobile: 16, tablet: 20, desktop: 24);
  }
}

/// A widget that builds different layouts for mobile, tablet, and desktop.
///
/// This is a convenience wrapper around [LayoutBuilder] that provides
/// the current breakpoint context.
///
/// ```dart
/// ResponsiveBuilder(
///   mobile: (context) => MobileLayout(),
///   tablet: (context) => TabletLayout(),
///   desktop: (context) => DesktopLayout(),
/// )
/// ```
class ResponsiveBuilder extends StatelessWidget {
  /// Builder for mobile layout (< 768px). Required.
  final Widget Function(BuildContext context) mobile;

  /// Builder for tablet layout (768–1023px).
  /// Falls back to [mobile] if not provided.
  final Widget Function(BuildContext context)? tablet;

  /// Builder for desktop layout (≥ 1024px).
  /// Falls back to [tablet], then [mobile] if not provided.
  final Widget Function(BuildContext context)? desktop;

  const ResponsiveBuilder({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
  });

  @override
  Widget build(BuildContext context) {
    if (Responsive.isDesktop(context)) {
      return (desktop ?? tablet ?? mobile)(context);
    }
    if (Responsive.isTablet(context)) {
      return (tablet ?? mobile)(context);
    }
    return mobile(context);
  }
}
