import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:intl/intl.dart';
import '../../core/theme/app_typography.dart';
import '../../core/theme/app_colors.dart';
import '../../providers/app_provider.dart';
import '../../widgets/zen_container.dart';
import '../result/result_reflection_screen.dart';

class ArchiveScreen extends StatelessWidget {
  const ArchiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Note: getHistoryItems returns a new list, so watch works fine if notifyListeners called.
    final history = context.watch<AppProvider>().getHistoryItems().reversed.toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('Design Journal', style: AppTypography.headingMedium),
      ),
      body: history.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.spa, size: 64, color: AppColors.stoneBeige.withValues(alpha: 0.5)),
                  const SizedBox(height: 16),
                  Text(
                    'Your sanctuary designs will appear here.',
                    style: AppTypography.bodyMedium.copyWith(color: AppColors.textMuted),
                  ),
                ],
              ).animate().fadeIn(),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(24),
              itemCount: history.length,
              separatorBuilder: (context, index) => const SizedBox(height: 32),
              itemBuilder: (context, index) {
                final item = history[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => ResultReflectionScreen(item: item))
                    );
                  },
                  child: ZenContainer(
                    padding: EdgeInsets.zero,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
                          child: Image.network(
                            item.resultImageUrl,
                            height: 200,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => Container(
                              height: 200,
                              color: AppColors.stoneBeige.withValues(alpha: 0.2),
                              child: const Center(child: Icon(Icons.broken_image)),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(24),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    DateFormat.yMMMd().format(item.timestamp),
                                    style: AppTypography.caption,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Sanctuary No. ${history.length - index}',
                                    style: AppTypography.headingMedium.copyWith(fontSize: 20),
                                  ),
                                ],
                              ),
                              const Icon(Icons.arrow_forward, color: AppColors.stoneBeige),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(delay: (index * 100).ms).moveY(begin: 20, end: 0),
                );
              },
            ),
    );
  }
}
