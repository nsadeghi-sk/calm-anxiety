import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class TrackingHistoryScreen extends StatefulWidget {
  const TrackingHistoryScreen({super.key});

  @override
  State<TrackingHistoryScreen> createState() => _TrackingHistoryScreenState();
}

class _TrackingHistoryScreenState extends State<TrackingHistoryScreen> {
  final String boxName = 'stress';

  static const Color primary = Color(0xFF7E8EF1);
  static const Color background = Color(0xFFF7F8FC);
  static const Color softLavender = Color(0xFFEDEBFF);

  String safe(dynamic v) =>
      (v == null || v.toString().isEmpty) ? '-' : v.toString();

  DropdownMenuItem<String> menuItem(String text) {
    return DropdownMenuItem(
      value: text,
      child: Align(
        alignment: Alignment.centerRight,
        child: Text(text, textAlign: TextAlign.right),
      ),
    );
  }

  void editItem(int index, Map item) {
    final thoughtController = TextEditingController(
      text: safe(item['thought']),
    );
    double level = double.tryParse(safe(item['level'])) ?? 5;
    String feeling = safe(item['feeling']);
    String reason = safe(item['reason']);

    showDialog(
      context: context,
      builder: (_) => Directionality(
        textDirection: TextDirection.rtl,
        child: StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              backgroundColor: background,
              title: const Center(
                child: Text(
                  'ویرایش وضعیت',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    DropdownButtonFormField<String>(
                      value: feeling,
                      alignment: AlignmentDirectional.centerStart,
                      decoration: InputDecoration(
                        labelText: 'حس فعلی',
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      items: [
                        menuItem('نگران و مضطرب'),
                        menuItem('خسته و بی‌حوصله'),
                        menuItem('عصبانی'),
                        menuItem('آرام و خوب'),
                        menuItem('سردرگم'),
                      ],
                      onChanged: (v) => setDialogState(() => feeling = v!),
                    ),

                    const SizedBox(height: 16),

                    Text(
                      'شدت: ${level.toInt()}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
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
                        label: level.toInt().toString(),
                        onChanged: (v) => setDialogState(() => level = v),
                      ),
                    ),

                    const SizedBox(height: 12),

                    DropdownButtonFormField<String>(
                      value: reason,
                      alignment: AlignmentDirectional.centerStart,
                      decoration: InputDecoration(
                        labelText: 'دلیل اصلی',
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      items: [
                        menuItem('فشار درس و امتحان'),
                        menuItem('رابطه با دوستان'),
                        menuItem('جو خانه و خانواده'),
                        menuItem('نگرانی درباره آینده'),
                        menuItem('بی‌دلیل و ناگهانی'),
                      ],
                      onChanged: (v) => setDialogState(() => reason = v!),
                    ),

                    const SizedBox(height: 16),

                    TextField(
                      controller: thoughtController,
                      maxLines: 3,
                      textAlign: TextAlign.right,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        labelText: 'فکر',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              actionsAlignment: MainAxisAlignment.center,
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('لغو'),
                ),
                ElevatedButton(
                  onPressed: () {
                    Hive.box(boxName).putAt(index, {
                      'feeling': feeling,
                      'reason': reason,
                      'level': level.toInt(),
                      'thought': thoughtController.text,
                      'date': safe(item['date']),
                    });

                    Navigator.pop(context);
                    setState(() {});
                  },
                  child: const Text('ذخیره'),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!Hive.isBoxOpen(boxName)) {
      return const Center(child: CircularProgressIndicator());
    }

    final box = Hive.box(boxName);

    if (box.isEmpty) {
      return const Center(child: Text('هیچ داده‌ای ثبت نشده'));
    }

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        color: background,
        child: ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: box.length,
          itemBuilder: (context, i) {
            final item = Map<String, dynamic>.from(box.getAt(i));

            return Card(
              elevation: 2,
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: softLavender,
                  child: const Icon(Icons.favorite_border, color: primary),
                ),
                title: Text(
                  '${safe(item['feeling'])} - شدت ${safe(item['level'])}',
                  textAlign: TextAlign.right,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  '${safe(item['reason'])}\nتاریخ: ${safe(item['date'])}',
                  textAlign: TextAlign.right,
                ),
                isThreeLine: true,
                onTap: () => editItem(i, item),
                trailing: IconButton(
                  icon: const Icon(
                    Icons.delete_outline,
                    color: Color(0xFFE57373),
                  ),
                  onPressed: () {
                    box.deleteAt(i);
                    setState(() {});
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
