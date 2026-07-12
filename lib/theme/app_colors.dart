import 'package:flutter/material.dart';
/// Centralized color palette for the ATS Resume Checker.
///
/// All colors are defined here to ensure design consistency
/// across every widget and screen.
class AppColors {
  AppColors._(); // Prevent instantiation
  // ── Primary ──────────────────────────────────────────────
  static const Color primary = Color(0xFF6C63FF);
  static const Color primaryDark = Color(0xFF5A52D5);
  static const Color primaryLight = Color(0xFF9B94FF);
  // ── Secondary (Accent) ──────────────────────────────────
  static const Color secondary = Color(0xFF00C9A7);
  static const Color secondaryDark = Color(0xFF00A88A);
  static const Color secondaryLight = Color(0xFF5EEAD4);
  // ── Backgrounds & Surfaces ──────────────────────────────
  static const Color background = Color(0xFFF8F9FE);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF1F3FB);
  // ── Text ────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFF1A1D3B);
  static const Color textSecondary = Color(0xFF6B7294);
  static const Color textHint = Color(0xFF9CA3C4);
  // ── Borders ─────────────────────────────────────────────
  static const Color border = Color(0xFFE2E5F1);
  static const Color borderLight = Color(0xFFF0F1F8);
  // ── Semantic / Status ───────────────────────────────────
  static const Color success = Color(0xFF22C55E);
  static const Color successLight = Color(0xFFDCFCE7);
  static const Color warning = Color(0xFFF59E0B);
  static const Color warningLight = Color(0xFFFEF3C7);
  static const Color error = Color(0xFFEF4444);
  static const Color errorLight = Color(0xFFFEE2E2);
  static const Color info = Color(0xFF3B82F6);
  static const Color infoLight = Color(0xFFDBEAFE);
  // ── Gradients ───────────────────────────────────────────
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, Color(0xFF8B5CF6)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const LinearGradient heroGradient = LinearGradient(
    colors: [Color(0xFF6C63FF), Color(0xFF4ECDC4)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const LinearGradient buttonGradient = LinearGradient(
    colors: [primary, primaryDark],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
  // ── Score Colors ────────────────────────────────────────
  /// Returns a color based on the ATS match score percentage.
  static Color scoreColor(double score) {
    if (score >= 90) return success;
    if (score >= 70) return const Color(0xFF84CC16); // Lime
    if (score >= 50) return warning;
    return error;
  }
  // ── Shadow ──────────────────────────────────────────────
  static List<BoxShadow> get cardShadow => [
        BoxShadow(
          color: primary.withValues(alpha: 0.06),
          blurRadius: 24,
          offset: const Offset(0, 8),
        ),
      ];
  static List<BoxShadow> get elevatedShadow => [
        BoxShadow(
          color: primary.withValues(alpha: 0.10),
          blurRadius: 32,
          offset: const Offset(0, 12),
        ),
      ];
}
