import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/theme/app_typography.dart';
import '../../../mock/mock_data.dart';
import '../../../providers/ritual_provider.dart';
import '../../../widgets/breathing_button.dart';
import '../../../widgets/material_tile.dart';

class Step2MaterialHarmony extends StatelessWidget {
  const Step2MaterialHarmony({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RitualProvider>();
    final selectedId = provider.selectedMaterialId;

    Color ambientColor = Colors.transparent;
    if (selectedId != null) {
      final material = MockData.materials.firstWhere((m) => m.id == selectedId);
      ambientColor = material.color.withValues(alpha: 0.05);
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 800),
      color: ambientColor,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Text(
              'Material Harmony',
              style: AppTypography.headingMedium,
            ).animate().fadeIn(),

            const SizedBox(height: 8),
            Text(
              'Select the tactile essence.',
              style: AppTypography.caption,
            ).animate().fadeIn(delay: 200.ms),

            const SizedBox(height: 32),

            Expanded(
              child: ListView.separated(
                itemCount: MockData.materials.length,
                separatorBuilder: (context, index) => const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  final material = MockData.materials[index];
                  final isSelected = material.id == selectedId;

                  return MaterialTile(
                    material: material,
                    isSelected: isSelected,
                    onTap: () {
                      context.read<RitualProvider>().selectMaterial(material.id);
                    },
                  ).animate().fadeIn(delay: (300 + index * 100).ms).moveX(begin: 10, end: 0);
                },
              ),
            ),

            const SizedBox(height: 24),

            SizedBox(
              height: 60,
              child: selectedId != null
                  ? BreathingButton(
                      text: 'Harmonize Fixtures',
                      onTap: () {
                        context.read<RitualProvider>().setStep(2);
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
