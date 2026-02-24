import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/theme/app_colors.dart';
import '../../../mock/mock_data.dart';
import '../../../providers/ritual_provider.dart';
import '../../../widgets/breathing_button.dart';
import '../../../widgets/ambient_slider.dart';
import '../../../widgets/zen_container.dart';

class Step3FixturesAtmosphere extends StatelessWidget {
  const Step3FixturesAtmosphere({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RitualProvider>();
    final selectedFixtureId = provider.selectedFixtureId;
    final lightingTemp = provider.lightingTemp;
    final ambienceLevel = provider.ambienceLevel;

    // Background adaptation based on lighting temp
    // Warm (1.0) -> Orange tint, Cool (0.0) -> Blue tint
    Color bgTint = Color.lerp(
      Colors.blue.withValues(alpha: 0.05),
      Colors.orange.withValues(alpha: 0.05),
      lightingTemp,
    )!;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 800),
      color: bgTint,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Text(
              'Atmosphere & Detail',
              style: AppTypography.headingMedium,
            ).animate().fadeIn(),

            const SizedBox(height: 32),

            // A. Fixture Finish
            ZenContainer(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
              child: Column(
                children: [
                  Text('Fixture Finish', style: AppTypography.bodyMedium),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: MockData.fixtures.map((fixture) {
                      final isSelected = fixture.id == selectedFixtureId;
                      return GestureDetector(
                        onTap: () => context.read<RitualProvider>().selectFixture(fixture.id),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: isSelected ? AppColors.stoneBeige : Colors.transparent,
                              width: 2,
                            ),
                          ),
                          child: Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: fixture.color,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.1),
                                  blurRadius: 5,
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 200.ms).moveY(begin: 20, end: 0),

            const SizedBox(height: 24),

            // B. Lighting Temperature
            ZenContainer(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
              child: Column(
                children: [
                  Text('Lighting Temperature', style: AppTypography.bodyMedium),
                  const SizedBox(height: 8),
                  AmbientSlider(
                    value: lightingTemp,
                    onChanged: (val) => context.read<RitualProvider>().setLightingTemp(val),
                    leftLabel: 'Cool',
                    rightLabel: 'Warm',
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 400.ms).moveY(begin: 20, end: 0),

            const SizedBox(height: 24),

            // C. Ambience Level
            ZenContainer(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
              child: Column(
                children: [
                  Text('Ambience Level', style: AppTypography.bodyMedium),
                  const SizedBox(height: 16),
                  ToggleButtons(
                    isSelected: [
                      ambienceLevel == 0,
                      ambienceLevel == 1,
                      ambienceLevel == 2,
                    ],
                    onPressed: (index) => context.read<RitualProvider>().setAmbienceLevel(index),
                    borderRadius: BorderRadius.circular(100),
                    selectedColor: Colors.white,
                    fillColor: AppColors.stoneBeige,
                    color: AppColors.textMuted,
                    constraints: const BoxConstraints(minWidth: 80, minHeight: 40),
                    children: const [
                      Text('Minimal'),
                      Text('Balanced'),
                      Text('Luxury'),
                    ],
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 600.ms).moveY(begin: 20, end: 0),

            const Spacer(),

            SizedBox(
              height: 60,
              child: selectedFixtureId != null
                  ? BreathingButton(
                      text: 'Reveal Transformation',
                      onTap: () {
                        context.read<RitualProvider>().setStep(3);
                      },
                      delay: 200.ms,
                    )
                  : const SizedBox(),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
