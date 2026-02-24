import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_typography.dart';

class BreathingButton extends StatefulWidget {
  final String text;
  final VoidCallback onTap;
  final Duration delay;
  final bool isSecondary;

  const BreathingButton({
    super.key,
    required this.text,
    required this.onTap,
    this.delay = Duration.zero,
    this.isSecondary = false,
  });

  @override
  State<BreathingButton> createState() => _BreathingButtonState();
}

class _BreathingButtonState extends State<BreathingButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bgColor = widget.isSecondary
        ? theme.colorScheme.surface
        : theme.primaryColor;
    final textColor = widget.isSecondary
        ? theme.colorScheme.onSurface
        : AppColors.textDark;

    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _isPressed ? 0.97 : 1.0,
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeOutCubic,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(100), // Pill shape
            boxShadow: [
              BoxShadow(
                color: widget.isSecondary
                  ? Colors.black.withValues(alpha: 0.05)
                  : theme.primaryColor.withValues(alpha: 0.3),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
            border: widget.isSecondary
                ? Border.all(color: Colors.black.withValues(alpha: 0.05))
                : null,
          ),
          child: Text(
            widget.text,
            style: AppTypography.bodyMedium.copyWith(
              color: textColor,
              fontWeight: FontWeight.w500,
              letterSpacing: 1.0,
            ),
          ),
        ),
      ),
    )
    .animate(delay: widget.delay)
    .fadeIn(duration: 600.ms, curve: Curves.easeInOutCubic)
    .moveY(begin: 20, end: 0, duration: 600.ms, curve: Curves.easeInOutCubic);
  }
}
