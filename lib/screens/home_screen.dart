import 'package:flutter/material.dart';

import 'anxiety_info_screen.dart';
import 'test_screen.dart';
import 'tracking/tracking_screen.dart';
import 'toolbox_screen.dart';
import 'thoughts_screen.dart';
import '../constants/app_colors.dart';
import '../services/language_service.dart';
import '../services/app_text.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool get fa => LanguageService.instance.isPersian;

  String t(String faText, String enText) => fa ? faText : enText;

  void showProjectInfo() {
    showDialog(
      context: context,
      builder: (_) => Directionality(
        textDirection: AppText.direction,
        child: AlertDialog(
          title: Center(
            child: Text(
              t('شناسنامه اثر', 'Project Information'),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          content: Text(
            fa
                ? '''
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
'''
                : '''
District 8 Education Department
Educational and Physical Education Office
Counseling Department

Designed and Prepared by:
Khadijeh Sadeghi

Role:
School Counselor

Shahid Tayyebeh Mehrnami High School

Academic Year:
2025–2026
''',
            textAlign: TextAlign.center,
            style: const TextStyle(height: 1.8),
          ),
          actionsAlignment: MainAxisAlignment.center,
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(t('بستن', 'Close')),
            ),
          ],
        ),
      ),
    );
  }

  void changeLanguage() {
    setState(() {
      if (LanguageService.instance.isPersian) {
        LanguageService.instance.setEnglish();
      } else {
        LanguageService.instance.setPersian();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: AppText.direction,
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F7FB),
        appBar: AppBar(
          title: Text(
            t(
              'مدیریت اضطراب و تنظیم هیجان',
              'Anxiety Management & Emotional Regulation',
            ),
          ),
          centerTitle: true,
          backgroundColor: Colors.transparent,
          elevation: 0,
          actions: [
            IconButton(
              icon: const Icon(Icons.language),
              onPressed: changeLanguage,
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 10),

              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF8A9CF8), Color(0xFFB8C4FF)],
                  ),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  children: [
                    const Icon(
                      Icons.self_improvement,
                      color: Colors.white,
                      size: 60,
                    ),
                    const SizedBox(height: 15),
                    Text(
                      t('به برنامه ذهن آرام خوش آمدید', 'Welcome to Calm Mind'),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: AppColors.background,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      t(
                        'یادگیری مهارت‌های آرام‌سازی و شناخت هیجان‌ها',
                        'Learn relaxation skills and understand emotions',
                      ),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 15,
                        height: 1.6,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  OutlinedButton.icon(
                    icon: const Icon(Icons.badge_outlined),
                    label: Text(t('شناسنامه اثر', 'Project Info')),
                    onPressed: showProjectInfo,
                  ),
                  const SizedBox(width: 10),
                  OutlinedButton.icon(
                    icon: const Icon(Icons.language),
                    label: Text(fa ? 'English' : 'فارسی'),
                    onPressed: changeLanguage,
                  ),
                ],
              ),

              const SizedBox(height: 25),

              Text(
                t('بخش‌های آموزشی', 'Educational Sections'),
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 18),

              _moduleCard(
                context,
                title: t('خودآگاهی و ردیابی', 'Self-Awareness & Tracking'),
                subtitle: t(
                  'ثبت احساسات و پیگیری اضطراب روزانه',
                  'Record feelings and track daily anxiety',
                ),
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

              _moduleCard(
                context,
                title: t('آموزش هیجان و اضطراب', 'Understanding Anxiety'),
                subtitle: t(
                  'آشنایی با اضطراب، استرس و احساسات',
                  'Learn about anxiety, stress, and emotions',
                ),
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

              _moduleCard(
                context,
                title: t('جعبه ابزار آرام‌سازی', 'Relaxation Toolbox'),
                subtitle: t(
                  'تمرین تنفس، مدیتیشن و آرام‌سازی',
                  'Breathing, meditation, and relaxation exercises',
                ),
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

              _moduleCard(
                context,
                title: t('تغییر افکار منفی', 'Changing Negative Thoughts'),
                subtitle: t(
                  'تمرین تبدیل افکار منفی به افکار سالم',
                  'Practice turning negative thoughts into balanced thoughts',
                ),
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

              _moduleCard(
                context,
                title: t('تست اضطراب', 'Anxiety Self-Test'),
                subtitle: t(
                  'ارزیابی اولیه سطح اضطراب',
                  'Initial assessment of anxiety level',
                ),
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
                    textAlign: fa ? TextAlign.right : TextAlign.left,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    subtitle,
                    textAlign: fa ? TextAlign.right : TextAlign.left,
                    style: const TextStyle(color: Colors.grey, height: 1.5),
                  ),
                ],
              ),
            ),

            Icon(
              fa ? Icons.arrow_back_ios : Icons.arrow_forward_ios,
              size: 18,
              color: Colors.grey,
            ),
          ],
        ),
      ),
    );
  }
}
