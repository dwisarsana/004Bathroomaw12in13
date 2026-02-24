import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/theme/app_colors.dart';
import '../../../providers/ritual_provider.dart';
import '../../../widgets/zen_container.dart';
import '../../../widgets/breathing_button.dart';

class Step1SpaceCapture extends StatefulWidget {
  const Step1SpaceCapture({super.key});

  @override
  State<Step1SpaceCapture> createState() => _Step1SpaceCaptureState();
}

class _Step1SpaceCaptureState extends State<Step1SpaceCapture> {
  bool _isUploading = false;

  void _pickImage() {
    setState(() => _isUploading = true);

    // Simulate upload delay
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        context.read<RitualProvider>().selectImage('https://images.unsplash.com/photo-1620626011915-f02699740808?q=80&w=600&auto=format&fit=crop'); // Mock original bathroom
        setState(() => _isUploading = false);
      }
    });
  }

  void _nextStep() {
    context.read<RitualProvider>().setStep(1);
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RitualProvider>();
    final hasImage = provider.selectedImagePath != null;

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          const SizedBox(height: 20),
          Text(
            'Sanctuary Origin',
            style: AppTypography.headingMedium,
          ).animate().fadeIn(),

          const SizedBox(height: 40),

          Expanded(
            child: GestureDetector(
              onTap: hasImage ? null : _pickImage,
              child: ZenContainer(
                width: double.infinity,
                padding: EdgeInsets.zero,
                color: AppColors.stoneBeige.withValues(alpha: 0.1),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(32),
                  child: Stack(
                    alignment: Alignment.center,
                    fit: StackFit.expand,
                    children: [
                      if (hasImage)
                        Image.network(
                          provider.selectedImagePath!,
                          fit: BoxFit.cover,
                        ).animate().fadeIn(duration: 800.ms),

                      if (!hasImage && !_isUploading)
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.camera_alt_outlined,
                              size: 48,
                              color: AppColors.textMuted.withValues(alpha: 0.5),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Capture your current space',
                              style: AppTypography.bodyMedium.copyWith(
                                color: AppColors.textMuted,
                              ),
                            ),
                          ],
                        ).animate().fadeIn(),

                      if (_isUploading)
                        const Center(
                          child: CircularProgressIndicator(
                            color: AppColors.stoneBeige,
                          ),
                        ),

                      if (hasImage)
                        Container(
                          color: Colors.black.withValues(alpha: 0.1), // Ambient overlay
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ).animate().scale(duration: 800.ms, curve: Curves.easeOutCubic),

          const SizedBox(height: 40),

          SizedBox(
            height: 60,
            child: hasImage
                ? BreathingButton(
                    text: 'Continue Ritual',
                    onTap: _nextStep,
                    delay: 200.ms,
                  )
                : const SizedBox(),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
