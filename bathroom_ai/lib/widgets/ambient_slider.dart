import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';

class AmbientSlider extends StatelessWidget {
  final double value;
  final ValueChanged<double> onChanged;
  final String? leftLabel;
  final String? rightLabel;

  const AmbientSlider({
    super.key,
    required this.value,
    required this.onChanged,
    this.leftLabel,
    this.rightLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: AppColors.stoneBeige,
            inactiveTrackColor: AppColors.warmGray.withValues(alpha: 0.3),
            thumbColor: AppColors.stoneBeige,
            overlayColor: AppColors.stoneBeige.withValues(alpha: 0.1),
            trackHeight: 2.0,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8.0),
            overlayShape: const RoundSliderOverlayShape(overlayRadius: 16.0),
          ),
          child: Slider(
            value: value,
            onChanged: onChanged,
          ),
        ),
        if (leftLabel != null || rightLabel != null)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (leftLabel != null)
                  Text(leftLabel!, style: Theme.of(context).textTheme.labelSmall),
                if (rightLabel != null)
                  Text(rightLabel!, style: Theme.of(context).textTheme.labelSmall),
              ],
            ),
          ),
      ],
    );
  }
}
