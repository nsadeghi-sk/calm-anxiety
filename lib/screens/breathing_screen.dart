import 'package:flutter/material.dart';

class BreathingScreen extends StatefulWidget {
  const BreathingScreen({super.key});

  @override
  State<BreathingScreen> createState() => _BreathingScreenState();
}

class _BreathingScreenState extends State<BreathingScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> animation;

  String breathingText = 'دم بگیر';

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    );

    animation = Tween<double>(
      begin: 160,
      end: 260,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.easeInOut));

    controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() {
          breathingText = 'بازدم';
        });

        controller.reverse();
      } else if (status == AnimationStatus.dismissed) {
        setState(() {
          breathingText = 'دم بگیر';
        });

        controller.forward();
      }
    });

    controller.forward();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,

      child: Scaffold(
        backgroundColor: const Color(0xFFF5F7FB),

        appBar: AppBar(title: const Text('تنفس آرام‌سازی'), centerTitle: true),

        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              const Text(
                'همراه دایره نفس بکش',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 50),

              AnimatedBuilder(
                animation: animation,

                builder: (context, child) {
                  return Container(
                    width: animation.value,
                    height: animation.value,

                    decoration: BoxDecoration(
                      shape: BoxShape.circle,

                      gradient: const LinearGradient(
                        colors: [Color(0xFF6C63FF), Color(0xFF5A54E8)],
                      ),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.deepPurple.withValues(alpha: 0.25),

                          blurRadius: 30,
                          spreadRadius: 5,
                        ),
                      ],
                    ),

                    child: Center(
                      child: Text(
                        breathingText,

                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 60),

              Container(
                margin: const EdgeInsets.symmetric(horizontal: 25),

                padding: const EdgeInsets.all(18),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),

                child: const Text(
                  '۴ ثانیه دم\n'
                  '۴ ثانیه بازدم\n\n'
                  'این تمرین را چند بار تکرار کن تا '
                  'بدنت آرام‌تر شود.',

                  textAlign: TextAlign.center,

                  style: TextStyle(fontSize: 18, height: 2),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
