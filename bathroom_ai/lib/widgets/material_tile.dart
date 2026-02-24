import 'package:flutter/material.dart';
import '../models/material_option.dart';
import '../core/theme/app_typography.dart';
import 'zen_container.dart';

class MaterialTile extends StatelessWidget {
  final MaterialOption material;
  final bool isSelected;
  final VoidCallback onTap;

  const MaterialTile({
    super.key,
    required this.material,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 1.0, end: isSelected ? 1.03 : 1.0),
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOutCubic,
        builder: (context, scale, child) {
          return Transform.scale(
            scale: scale,
            child: ZenContainer(
              padding: const EdgeInsets.all(20),
              color: isSelected
                  ? material.color.withValues(alpha: 0.1)
                  : Colors.transparent,
              hasShadow: isSelected,
              child: Row(
                children: [
                  // Material Preview Circle
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: material.color,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 20),
                  // Text Info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          material.name,
                          style: AppTypography.headingMedium.copyWith(fontSize: 20),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          material.description,
                          style: AppTypography.caption,
                        ),
                      ],
                    ),
                  ),
                  // Selection Indicator
                  if (isSelected)
                    Icon(
                      Icons.check_circle_outline,
                      color: Theme.of(context).primaryColor,
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
