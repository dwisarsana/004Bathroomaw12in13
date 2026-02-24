import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:uuid/uuid.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/theme/app_colors.dart';
import '../../../providers/ritual_provider.dart';
import '../../../providers/app_provider.dart';
import '../../../models/history_item.dart';
import '../../../widgets/breathing_button.dart';
import '../../../widgets/soft_fade_switcher.dart';

class Step4ReflectionTransformation extends StatefulWidget {
  const Step4ReflectionTransformation({super.key});

  @override
  State<Step4ReflectionTransformation> createState() => _Step4ReflectionTransformationState();
}

class _Step4ReflectionTransformationState extends State<Step4ReflectionTransformation> {
  int _processState = 0;
  final List<String> _processTexts = [
    'Harmonizing elements...',
    'Balancing materials...',
    'Optimizing light diffusion...',
    'Refining spatial harmony...',
  ];
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startProcessing();
  }

  void _startProcessing() {
    _timer = Timer.periodic(const Duration(milliseconds: 2000), (timer) {
      if (!mounted) return;

      setState(() {
        if (_processState < _processTexts.length) {
          _processState++;
        } else {
          _timer?.cancel();
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _saveToArchive() {
    final ritual = context.read<RitualProvider>();
    final app = context.read<AppProvider>();

    // Mock result URL
    final resultImageUrl = 'https://images.unsplash.com/photo-1600607686527-6fb886090705?q=80&w=600&auto=format&fit=crop';

    final item = HistoryItem(
      id: const Uuid().v4(),
      styleId: ritual.selectedStyleId ?? 'unknown',
      materialId: ritual.selectedMaterialId ?? 'unknown',
      fixtureId: ritual.selectedFixtureId ?? 'unknown',
      lightingTemp: ritual.lightingTemp,
      ambienceLevel: ritual.ambienceLevel,
      timestamp: DateTime.now(),
      resultImageUrl: resultImageUrl,
    );

    app.addHistoryItem(item);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Design saved to Archive')),
    );
    Navigator.popUntil(context, (route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    final isProcessing = _processState < _processTexts.length;
    final resultImage = 'https://images.unsplash.com/photo-1600607686527-6fb886090705?q=80&w=600&auto=format&fit=crop';

    if (isProcessing) {
      return Container(
        color: AppColors.darkBackground,
        child: Center(
          child: SoftFadeSwitcher(
            key: ValueKey(_processState),
            child: Text(
              _processTexts[_processState],
              style: AppTypography.headingMedium.copyWith(color: AppColors.textLight),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      );
    }

    return Stack(
      fit: StackFit.expand,
      children: [
        Image.network(
          resultImage,
          fit: BoxFit.cover,
        ).animate().fadeIn(duration: 2000.ms),

        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.transparent,
                Colors.black.withValues(alpha: 0.6),
              ],
            ),
          ),
        ),

        Center(
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.3),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 1),
            ),
            child: const Icon(Icons.compare_arrows, color: Colors.white),
          ),
        ).animate().fadeIn(delay: 2000.ms),

        Positioned(
          bottom: 40,
          left: 24,
          right: 24,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Sanctuary realized.',
                style: AppTypography.headingMedium.copyWith(color: Colors.white),
              ).animate().fadeIn(delay: 1500.ms),

              const SizedBox(height: 32),

              BreathingButton(
                text: 'Save to Archive',
                onTap: _saveToArchive,
                delay: 2000.ms,
              ),

              const SizedBox(height: 16),

              TextButton(
                onPressed: () {
                   Navigator.popUntil(context, (route) => route.isFirst);
                },
                child: Text(
                  'Start New Ritual',
                  style: AppTypography.bodyMedium.copyWith(color: Colors.white70),
                ),
              ).animate().fadeIn(delay: 2500.ms),
            ],
          ),
        ),
      ],
    );
  }
}
