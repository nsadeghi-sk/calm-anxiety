import 'package:flutter/material.dart';
import '../services/data_service.dart';
import 'thoughts_detail_screen.dart';

class ThoughtsScreen extends StatefulWidget {
  const ThoughtsScreen({super.key});

  @override
  State<ThoughtsScreen> createState() => _ThoughtsScreenState();
}

class _ThoughtsScreenState extends State<ThoughtsScreen> {
  List items = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    load();
  }

  void load() async {
    items = await DataService.loadThoughtsInfo();
    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('بازسازی افکار')),
        body: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: items.length,
          itemBuilder: (context, index) {
            final item = items[index];

            final colors = [
              const Color(0xFFE6F0FA), // sky blue
              const Color(0xFFE7F4EA), // sage green
              const Color(0xFFF1E8FF), // lavender
              const Color(0xFFFFF4E5), // warm beige
              const Color(0xFFFFEEF2), // soft rose
              const Color(0xFFF0F7F4),
            ];

            final cardColor = colors[index % colors.length];

            return Card(
              color: cardColor,
              elevation: 1,
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              child: ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.8),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.psychology, color: Color(0xFF7D68A6)),
                ),

                title: Text(
                  item['title'],
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),

                trailing: const Icon(
                  Icons.arrow_forward_ios,
                  color: Color(0xFF7D68A6),
                  size: 18,
                ),

                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ThoughtsDetailScreen(
                        title: item['title'],
                        content: item['content'],
                      ),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
