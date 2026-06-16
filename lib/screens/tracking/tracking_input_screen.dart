import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:shamsi_date/shamsi_date.dart';

const String kBoxName = 'stress';

class TrackingInputScreen extends StatefulWidget {
  const TrackingInputScreen({super.key});

  @override
  State<TrackingInputScreen> createState() => _TrackingInputScreenState();
}

class _TrackingInputScreenState extends State<TrackingInputScreen> {
  final thoughtController = TextEditingController();

  String feeling = 'نگران و مضطرب';
  String reason = 'فشار درس و امتحان';
  double level = 5;

  static const Color primary = Color(0xFF7E8EF1);
  static const Color background = Color(0xFFF7F8FC);
  static const Color softLavender = Color(0xFFEDEBFF);

  final List<String> feelings = [
    'نگران و مضطرب',
    'خسته و بی‌حوصله',
    'عصبانی',
    'آرام و خوب',
    'سردرگم',
  ];

  final List<String> reasons = [
    'فشار درس و امتحان',
    'رابطه با دوستان',
    'جو خانه و خانواده',
    'نگرانی درباره آینده',
    'بی‌دلیل و ناگهانی',
  ];

  DropdownMenuItem<String> menuItem(String text) {
    return DropdownMenuItem<String>(
      value: text,
      alignment: AlignmentDirectional.centerStart,
      child: SizedBox(
        width: double.infinity,
        child: Text(
          text,
          textAlign: TextAlign.right,
          textDirection: TextDirection.rtl,
        ),
      ),
    );
  }

  List<Widget> selectedItems(List<String> items) {
    return items.map((text) {
      return Align(
        alignment: Alignment.centerRight,
        child: Text(
          text,
          textAlign: TextAlign.right,
          textDirection: TextDirection.rtl,
        ),
      );
    }).toList();
  }

  String toFa(String input) {
    const en = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
    const fa = ['۰', '۱', '۲', '۳', '۴', '۵', '۶', '۷', '۸', '۹'];

    for (int i = 0; i < en.length; i++) {
      input = input.replaceAll(en[i], fa[i]);
    }
    return input;
  }

  String analysisText() {
    final n = level.toInt();

    if (n <= 4) {
      return 'اضطراب تو طبیعی است و حتی می‌تواند کمک کند بهتر درس بخوانی.';
    } else if (n <= 7) {
      return 'بدنت دارد هشدار می‌دهد؛ کمی استراحت کن و تنفس عمیق انجام بده.';
    } else {
      return 'اضطراب بالاست؛ همین الان از تمرین آرام‌سازی استفاده کن و در اولین فرصت با مشاور صحبت کن.';
    }
  }

  void save() {
    final box = Hive.box(kBoxName);

    final now = Jalali.now();
    final date = '${now.year}/${now.month}/${now.day}';

    box.add({
      'feeling': feeling,
      'reason': reason,
      'level': level.toInt(),
      'thought': thoughtController.text.trim(),
      'date': date,
      'analysis': analysisText(),
    });

    thoughtController.clear();

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('ذخیره شد ✔')));

    setState(() {
      level = 5;
      feeling = 'نگران و مضطرب';
      reason = 'فشار درس و امتحان';
    });
  }

  @override
  void dispose() {
    thoughtController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        color: background,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'ردیاب روزانه',
                textAlign: TextAlign.right,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 16),

              const Text('۱. الان چه حسی داری؟', textAlign: TextAlign.right),

              const SizedBox(height: 8),

              DropdownButtonFormField<String>(
                value: feeling,
                isExpanded: true,
                menuMaxHeight: 300,
                alignment: AlignmentDirectional.centerStart,
                selectedItemBuilder: (context) => selectedItems(feelings),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                items: feelings.map(menuItem).toList(),
                onChanged: (v) => setState(() => feeling = v!),
              ),

              const SizedBox(height: 20),

              Text(
                '۲. شدت حس من: ${toFa(level.toInt().toString())} از ۱۰',
                textAlign: TextAlign.right,
              ),

              SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  activeTrackColor: primary,
                  thumbColor: primary,
                  overlayColor: const Color(0x337E8EF1),
                  inactiveTrackColor: softLavender,
                ),
                child: Slider(
                  value: level,
                  min: 1,
                  max: 10,
                  divisions: 9,
                  label: toFa(level.toInt().toString()),
                  onChanged: (v) => setState(() => level = v),
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                '۳. منبع اصلی این حس کجاست؟',
                textAlign: TextAlign.right,
              ),

              const SizedBox(height: 8),

              DropdownButtonFormField<String>(
                value: reason,
                isExpanded: true,
                menuMaxHeight: 300,
                alignment: AlignmentDirectional.centerStart,
                selectedItemBuilder: (context) => selectedItems(reasons),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                items: reasons.map(menuItem).toList(),
                onChanged: (v) => setState(() => reason = v!),
              ),

              const SizedBox(height: 20),

              const Text(
                'تمرین ردیابی افکار',
                textAlign: TextAlign.right,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              TextField(
                controller: thoughtController,
                maxLines: 4,
                textAlign: TextAlign.right,
                textDirection: TextDirection.rtl,
                decoration: InputDecoration(
                  hintText:
                      'من الان نگرانِ ........ هستم، چون فکر می‌کنم که ........ اتفاق می‌افتد.',
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Card(
                color: softLavender,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Text(
                    analysisText(),
                    textAlign: TextAlign.right,
                    style: const TextStyle(height: 1.8),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: save,
                  child: const Text('ثبت وضعیت'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
