import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/ritual_provider.dart';
import '../../widgets/soft_fade_switcher.dart';
import 'steps/step_1_space_capture.dart';
import 'steps/step_2_material_harmony.dart';
import 'steps/step_3_fixtures_atmosphere.dart';
import 'steps/step_4_reflection_transformation.dart';

class ProductionFlowScreen extends StatelessWidget {
  const ProductionFlowScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Consumer<RitualProvider>(
          builder: (context, provider, child) {
            return SoftFadeSwitcher(
              key: ValueKey(provider.currentStep),
              child: _buildStep(context, provider.currentStep),
            );
          },
        ),
      ),
    );
  }

  Widget _buildStep(BuildContext context, int step) {
    switch (step) {
      case 0:
        return const Step1SpaceCapture();
      case 1:
        return const Step2MaterialHarmony();
      case 2:
        return const Step3FixturesAtmosphere();
      case 3:
        return const Step4ReflectionTransformation();
      default:
        return const SizedBox();
    }
  }
}
