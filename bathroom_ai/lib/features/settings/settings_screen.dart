import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_typography.dart';
import '../../core/theme/app_colors.dart';
import '../../providers/app_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text('Calm Controls', style: AppTypography.headingMedium),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          _buildSectionHeader('Appearance'),
          SwitchListTile(
            title: Text('Dark Sanctuary', style: AppTypography.bodyLarge),
            value: provider.isDarkMode,
            onChanged: (val) => context.read<AppProvider>().toggleTheme(val),
          ),

          const SizedBox(height: 32),
          _buildSectionHeader('Ritual'),
          SwitchListTile(
            title: Text('Quick Design Mode', style: AppTypography.bodyLarge),
            subtitle: Text('Faster transitions', style: AppTypography.caption),
            value: provider.isQuickRitual,
            onChanged: (val) => context.read<AppProvider>().setRitualMode(val),
          ),

          const SizedBox(height: 32),
          _buildSectionHeader('Premium Simulation'),
          SwitchListTile(
            title: Text('Unlock Premium Assets', style: AppTypography.bodyLarge),
            value: provider.isPremiumMock,
            onChanged: (val) => context.read<AppProvider>().setPremiumMock(val),
          ),

          const SizedBox(height: 32),
          _buildSectionHeader('Data'),
          ListTile(
            title: Text('Clear Design Journal', style: AppTypography.bodyLarge.copyWith(color: AppColors.error)),
            onTap: () {
              context.read<AppProvider>().clearHistory();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Journal cleared')),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(
        title.toUpperCase(),
        style: AppTypography.caption.copyWith(letterSpacing: 2.0, fontWeight: FontWeight.bold),
      ),
    );
  }
}
