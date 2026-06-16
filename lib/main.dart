import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'screens/welcome_screen.dart';
import '../constants/app_colors.dart';
import 'services/language_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  if (!Hive.isBoxOpen('stress')) {
    await Hive.openBox('stress');
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF7F8FC),

        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF7E8EF1),
          foregroundColor: AppColors.background,
          elevation: 0,
        ),

        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF7E8EF1)),

        cardTheme: CardThemeData(
          color: AppColors.background,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
      ),

      home: AnimatedBuilder(
        animation: LanguageService.instance,
        builder: (_, __) {
          return const WelcomeScreen();
        },
      ),
    );
  }
}
