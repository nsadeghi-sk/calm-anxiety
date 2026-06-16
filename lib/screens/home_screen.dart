import 'package:flutter/material.dart';
import 'anxiety_info_screen.dart';
import 'test_screen.dart';
import 'tracking/tracking_screen.dart';
import 'toolbox_screen.dart';
import 'thoughts_screen.dart';
import '../constants/app_colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,

      child: Scaffold(
        backgroundColor: const Color(0xFFF5F7FB),

        appBar: AppBar(
          title: const Text('مدیریت اضطراب و تنظیم هیجان'),
          centerTitle: true,
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),

        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,

            children: [
              const SizedBox(height: 10),

              // HEADER
              Container(
                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF8A9CF8), Color(0xFFB8C4FF)],
                  ),
                  borderRadius: BorderRadius.circular(24),
                ),

                child: const Column(
                  children: [
                    Icon(Icons.self_improvement, color: Colors.white, size: 60),

                    SizedBox(height: 15),

                    Text(
                      'به برنامه ذهن آرام خوش آمدید',
                      textAlign: TextAlign.center,

                      style: TextStyle(
                        color: AppColors.background,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 10),

                    Text(
                      'یادگیری مهارت‌های آرام‌سازی و شناخت هیجان‌ها',
                      textAlign: TextAlign.center,

                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 15,
                        height: 1.6,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              Center(
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.badge_outlined),
                  label: const Text('شناسنامه اثر'),
                  onPressed: () {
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

طراحی و تدوین:
خدیجه صادقی

سمت:
مشاور

دبیرستان شهید طیبه مهرنامی

سال تحصیلی:
۱۴۰۴-۱۴۰۵
''',
                            textAlign: TextAlign.center,
                            style: TextStyle(height: 1.8),
                          ),
                          actions: [
                            TextButton(
                              onPressed: Navigator.of(context).pop,
                              child: const Text('بستن'),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 25),

              // SECTION TITLE
              const Text(
                'بخش‌های آموزشی',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 18),

              // 1
              _moduleCard(
                context,
                title: 'خودآگاهی و ردیابی',
                subtitle: 'ثبت احساسات و پیگیری استرس روزانه',
                icon: Icons.track_changes,
                color: const Color.fromARGB(255, 178, 188, 252),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const TrackingScreen()),
                  );
                },
              ),

              const SizedBox(height: 15),

              // 2
              _moduleCard(
                context,
                title: 'آموزش هیجان و استرس',
                subtitle: 'آشنایی با اضطراب، استرس و احساسات',
                icon: Icons.menu_book,
                color: const Color(0xFFE6F0FA),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const AnxietyInfoScreen(),
                    ),
                  );
                },
              ),

              const SizedBox(height: 15),

              // 3
              _moduleCard(
                context,
                title: 'جعبه ابزار آرام‌سازی',
                subtitle: 'تمرین تنفس، مدیتیشن و آرام‌سازی',
                icon: Icons.spa,
                color: const Color.fromARGB(255, 243, 188, 236),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ToolboxScreen()),
                  );
                },
              ),

              const SizedBox(height: 15),

              // 4
              _moduleCard(
                context,
                title: 'تغییر افکار منفی',
                subtitle: 'تمرین تبدیل افکار منفی به افکار سالم',
                icon: Icons.psychology,
                color: const Color(0xFFF1E8FF),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ThoughtsScreen()),
                  );
                },
              ),

              const SizedBox(height: 15),

              // 5
              _moduleCard(
                context,
                title: 'تست اضطراب',
                subtitle: 'ارزیابی اولیه سطح اضطراب',
                icon: Icons.fact_check,
                color: const Color.fromARGB(255, 199, 218, 247),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const TestScreen()),
                  );
                },
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _moduleCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,

      child: Container(
        padding: const EdgeInsets.all(18),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),

        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, color: const Color(0xFF5C6370), size: 28),
            ),

            const SizedBox(width: 16),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    subtitle,
                    style: const TextStyle(color: Colors.grey, height: 1.5),
                  ),
                ],
              ),
            ),

            const Icon(Icons.arrow_forward_ios, size: 18, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
