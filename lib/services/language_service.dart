import 'package:flutter/material.dart';

class LanguageService extends ChangeNotifier {
  static final LanguageService instance = LanguageService();

  bool isPersian = true;

  void setPersian() {
    isPersian = true;
    notifyListeners();
  }

  void setEnglish() {
    isPersian = false;
    notifyListeners();
  }
}
