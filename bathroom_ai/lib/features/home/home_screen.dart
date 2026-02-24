import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../mock/mock_data.dart';
import '../../providers/ritual_provider.dart';
import '../../widgets/breathing_button.dart';
import '../../widgets/soft_fade_switcher.dart';
import '../../widgets/zen_container.dart';
import '../production/production_flow_screen.dart';
import '../archive/archive_screen.dart';
import '../settings/settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentStyleIndex = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startAutoScroll();
  }

  void _startAutoScroll() {
    _timer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (mounted) {
        setState(() {
          _currentStyleIndex = (_currentStyleIndex + 1) % MockData.spaStyles.length;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startRitual(BuildContext context, {String? styleId}) {
    final ritualProvider = context.read<RitualProvider>();
    ritualProvider.resetRitual();
    if (styleId != null) {
      ritualProvider.selectStyle(styleId);
    }

    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const ProductionFlowScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 800),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentStyle = MockData.spaStyles[_currentStyleIndex];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Top Navigation
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.settings_outlined, color: AppColors.textMuted),
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsScreen())),
                  ),
                  IconButton(
                    icon: const Icon(Icons.book_outlined, color: AppColors.textMuted),
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ArchiveScreen())),
                  ),
                ],
              ),
            ),

            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                children: [
                  Text(
                    'Create Your Spa Bathroom',
                    style: AppTypography.headingLarge,
                    textAlign: TextAlign.center,
                  ).animate().fadeIn(duration: 800.ms).moveY(begin: -20, end: 0),
                  const SizedBox(height: 8),
                  Text(
                    'Design a space of calm and clarity.',
                    style: AppTypography.bodyLarge.copyWith(color: AppColors.textMuted),
                    textAlign: TextAlign.center,
                  ).animate().fadeIn(delay: 200.ms, duration: 800.ms),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Centerpiece - Floating Sanctuary Preview
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: GestureDetector(
                  onTap: () => _startRitual(context, styleId: currentStyle.id),
                  child: ZenContainer(
                    padding: EdgeInsets.zero,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(32),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          SoftFadeSwitcher(
                            key: ValueKey(currentStyle.id),
                            child: Image.network(
                              currentStyle.previewImageUrl,
                              fit: BoxFit.cover,
                              width: double.infinity,
                              height: double.infinity,
                              loadingBuilder: (context, child, loadingProgress) {
                                if (loadingProgress == null) return child;
                                return Container(color: AppColors.stoneBeige.withValues(alpha: 0.1));
                              },
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  color: AppColors.stoneBeige.withValues(alpha: 0.1),
                                  child: const Center(
                                    child: Icon(Icons.spa, color: AppColors.warmGray, size: 48),
                                  ),
                                );
                              },
                            ),
                          ),
                          // Subtle overlay
                          Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.transparent,
                                  Colors.black.withValues(alpha: 0.3),
                                ],
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 24,
                            left: 24,
                            right: 24,
                            child: SoftFadeSwitcher(
                              key: ValueKey('text_${currentStyle.id}'),
                              child: Text(
                                currentStyle.name,
                                style: AppTypography.headingMedium.copyWith(
                                  color: Colors.white,
                                  shadows: [
                                    Shadow(
                                      color: Colors.black.withValues(alpha: 0.5),
                                      blurRadius: 10,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ).animate().fadeIn(delay: 400.ms, duration: 1000.ms),

            const SizedBox(height: 32),

            // Ritual Shortcut Options
            SizedBox(
              height: 48,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                scrollDirection: Axis.horizontal,
                itemCount: MockData.spaStyles.length,
                separatorBuilder: (context, index) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final style = MockData.spaStyles[index];
                  return GestureDetector(
                    onTap: () => _startRitual(context, styleId: style.id),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surface,
                        borderRadius: BorderRadius.circular(100),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        style.name,
                        style: AppTypography.bodyMedium.copyWith(fontSize: 14),
                      ),
                    ),
                  );
                },
              ),
            ).animate().fadeIn(delay: 600.ms).moveY(begin: 20, end: 0),

            const SizedBox(height: 32),

            // Begin Ritual Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: BreathingButton(
                text: 'Begin Ritual',
                onTap: () => _startRitual(context),
                delay: 800.ms,
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
