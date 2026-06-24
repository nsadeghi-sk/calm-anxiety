import 'package:flutter/material.dart';
import '../../services/language_service.dart';
import 'welcome_screen.dart';

class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Choose Language',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                LanguageService.instance.setPersian();

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const WelcomeScreen()),
                );
              },
              child: const Text('فارسی'),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                LanguageService.instance.setEnglish();

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const WelcomeScreen()),
                );
              },
              child: const Text('English'),
            ),
          ],
        ),
      ),
    );
  }
}
