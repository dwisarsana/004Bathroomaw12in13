import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../models/history_item.dart';
import '../../core/theme/app_typography.dart';
import '../../widgets/zen_container.dart';

class ResultReflectionScreen extends StatelessWidget {
  final HistoryItem item;

  const ResultReflectionScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            item.resultImageUrl,
            fit: BoxFit.cover,
          ),

          Positioned(
            top: 50,
            left: 20,
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
          ),

          Positioned(
            bottom: 40,
            left: 24,
            right: 24,
            child: ZenContainer(
              color: Colors.white.withValues(alpha: 0.8), // Frosted glass mock
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Design Reflection',
                    style: AppTypography.headingMedium,
                  ),
                  const SizedBox(height: 16),
                  _buildRow('Style ID', item.styleId),
                  _buildRow('Material ID', item.materialId),
                  _buildRow('Date', DateFormat.yMMMd().format(item.timestamp)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTypography.caption),
          Flexible(
            child: Text(
              value,
              style: AppTypography.bodyMedium.copyWith(fontWeight: FontWeight.bold),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
