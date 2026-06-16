import 'package:flutter/material.dart';
import 'home_screen.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  void initState() {
    super.initState();
  }

  void showCertificateInfo() {
    showDialog(
      context: context,
      builder: (_) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: const Text('شناسنامه اثر'),
          content: const Text(
            '''
مدیریت آموزش و پرورش منطقه ۸ تهران
معاونت پرورشی و تربیت بدنی
کارشناسی مشاوره

نام و نام خانوادگی: خدیجه صادقی
سمت: مشاور

دبیرستان شهید طیبه مهرنامی
سال تحصیلی ۱۴۰۵-۱۴۰۴
''',
            textAlign: TextAlign.center,
            style: TextStyle(height: 1.8),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('بستن'),
            ),
          ],
        ),
      ),
    );
  }

  void goToHome() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F8FC),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const Spacer(),

                const Icon(
                  Icons.self_improvement,
                  size: 90,
                  color: Color(0xFF6C63FF),
                ),

                const SizedBox(height: 24),

                const Text(
                  'مدیریت اضطراب و تنظیم هیجان',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2D2D2D),
                  ),
                ),

                const SizedBox(height: 16),

                const Text(
                  'نرم‌افزار آموزشی ویژه دانش‌آموزان برای شناخت اضطراب، مدیریت هیجان، آرام‌سازی و تقویت خودآگاهی',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    height: 1.8,
                    color: Colors.black54,
                  ),
                ),

                const Spacer(),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: showCertificateInfo,
                    child: const Text('شناسنامه اثر'),
                  ),
                ),

                const SizedBox(height: 12),

                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: goToHome,
                    child: const Text('ورود به برنامه'),
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  'دبیرستان شهید طیبه مهرنامی',
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
