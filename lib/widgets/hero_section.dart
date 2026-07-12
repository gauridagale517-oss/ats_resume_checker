import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../utils/constants.dart';
import '../utils/responsive.dart';

/// Full-width gradient banner introducing the app.
///
/// Shows the app name, tagline, and a few soft decorative circles for
/// visual interest. Height adapts between mobile and desktop via
/// [Responsive].
class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final height = Responsive.value<double>(
      context,
      mobile: AppConstants.heroHeightMobile,
      desktop: AppConstants.heroHeightDesktop,
    );

    return Container(
      width: double.infinity,
      height: height,
      decoration: const BoxDecoration(gradient: AppColors.heroGradient),
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          // Decorative circles
          Positioned(
            top: -60,
            right: -40,
            child: _decorCircle(140, 0.12),
          ),
          Positioned(
            bottom: -80,
            left: -60,
            child: _decorCircle(200, 0.10),
          ),
          Positioned(
            top: 40,
            left: Responsive.isMobile(context) ? -30 : 60,
            child: _decorCircle(70, 0.08),
          ),

          // Content
          Center(
            child: Padding(
              padding: Responsive.horizontalPadding(context),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Icon(
                      Icons.fact_check_outlined,
                      color: Colors.white,
                      size: 32,
                    ),
                  ).animate().fadeIn(duration: 500.ms).scale(
                        begin: const Offset(0.8, 0.8),
                        end: const Offset(1, 1),
                      ),
                  const SizedBox(height: 20),
                  Text(
                    AppConstants.appName,
                    textAlign: TextAlign.center,
                    style: (Responsive.isMobile(context)
                            ? AppTextStyles.h2
                            : AppTextStyles.h1)
                        .copyWith(color: Colors.white),
                  ).animate().fadeIn(delay: 100.ms, duration: 500.ms).slideY(
                        begin: 0.2,
                        end: 0,
                      ),
                  const SizedBox(height: 12),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 560),
                    child: Text(
                      AppConstants.appTagline,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.heroSubtitle,
                    ),
                  ).animate().fadeIn(delay: 200.ms, duration: 500.ms),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _decorCircle(double size, double opacity) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withValues(alpha: opacity),
      ),
    );
  }
}