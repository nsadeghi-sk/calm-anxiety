import 'package:flutter/material.dart';
import 'language_service.dart';

class AppText {
  static bool get fa => LanguageService.instance.isPersian;

  static TextDirection get direction =>
      fa ? TextDirection.rtl : TextDirection.ltr;

  static String get appTitle => fa ? 'مدیریت اضطراب' : 'Anxiety Management';

  static String get tracking => fa ? 'ثبت' : 'Track';

  static String get history => fa ? 'تاریخچه' : 'History';

  static String get explanation => fa ? 'توضیحات' : 'Learn';

  static String get enterApp => fa ? 'ورود به برنامه' : 'Enter App';

  static String get projectInfo => fa ? 'شناسنامه اثر' : 'Project Information';
}
