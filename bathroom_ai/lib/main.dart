import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_colors.dart';
import 'core/theme/app_typography.dart';
import 'core/storage/storage_service.dart';
import 'providers/app_provider.dart';
import 'providers/ritual_provider.dart';

// Placeholder for Home Screen
import 'features/home/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Storage Service
  final storageService = await StorageService.init();

  // Lock orientation to portrait for Zen feel
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppProvider(storageService)),
        ChangeNotifierProvider(create: (_) => RitualProvider(storageService)),
      ],
      child: const BathroomAIApp(),
    ),
  );
}

class BathroomAIApp extends StatelessWidget {
  const BathroomAIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, appProvider, child) {
        return MaterialApp(
          title: 'Bathroom AI',
          debugShowCheckedModeBanner: false,
          themeMode: appProvider.isDarkMode ? ThemeMode.dark : ThemeMode.light,
          theme: _buildTheme(false),
          darkTheme: _buildTheme(true),
          home: const HomeScreen(), // Will fail until HomeScreen exists
        );
      },
    );
  }

  ThemeData _buildTheme(bool isDark) {
    final base = isDark ? ThemeData.dark() : ThemeData.light();
    final bgColor = isDark ? AppColors.darkBackground : AppColors.lightBackground;
    final primaryText = isDark ? AppColors.textLight : AppColors.textDark;

    return base.copyWith(
      scaffoldBackgroundColor: bgColor,
      primaryColor: AppColors.stoneBeige,
      colorScheme: base.colorScheme.copyWith(
        primary: AppColors.stoneBeige,
        secondary: AppColors.warmGray,
        surface: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        onSurface: primaryText,
      ),
      textTheme: AppTypography.getTextTheme(isDark),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: primaryText),
        titleTextStyle: AppTypography.headingMedium.copyWith(color: primaryText),
      ),
    );
  }
}
