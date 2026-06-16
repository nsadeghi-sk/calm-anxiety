import 'dart:convert';
import 'package:flutter/services.dart';

class DataService {
  static Future<List<dynamic>> loadQuestions() async {
    final data = await rootBundle.loadString('assets/data/questions.json');
    return jsonDecode(data);
  }

  static Future<Map<String, dynamic>> loadResults() async {
    final data = await rootBundle.loadString('assets/data/results.json');
    return jsonDecode(data);
  }

  static Future<List<dynamic>> loadAnxietyInfo() async {
    final String data = await rootBundle.loadString(
      'assets/data/anxiety_info.json',
    );

    return jsonDecode(data);
  }

  static Future<List> loadToolboxInfo() async {
    final data = await rootBundle.loadString('assets/data/toolbox_info.json');
    return json.decode(data);
  }

  static Future<List> loadThoughtsInfo() async {
    final data = await rootBundle.loadString('assets/data/thoughts_info.json');
    return json.decode(data);
  }
}
