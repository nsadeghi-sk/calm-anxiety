import 'package:flutter/material.dart';
import '../services/data_service.dart';
import 'anxiety_detail_screen.dart';

class AnxietyInfoScreen extends StatefulWidget {
  const AnxietyInfoScreen({super.key});

  @override
  State<AnxietyInfoScreen> createState() => _AnxietyInfoScreenState();
}

class _AnxietyInfoScreenState extends State<AnxietyInfoScreen> {
  List items = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    load();
  }

  void load() async {
    items = await DataService.loadAnxietyInfo();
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
        appBar: AppBar(title: const Text('آشنایی با اضطراب')),

        body: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: items.length,

          itemBuilder: (context, index) {
            final item = items[index];
            final colors = [
              const Color(0xFFE6F0FA), // blue
              const Color(0xFFE7F4EA), // green
              const Color(0xFFF1E8FF), // lavender
              const Color(0xFFFFF4E5), // peach
              const Color(0xFFFFEEF2), // pink
              const Color(0xFFF5F5DC), // cream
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
                    color: Colors.white.withOpacity(0.85),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.menu_book,
                    color: Color(0xFF4D7EA8),
                    size: 24,
                  ),
                ),

                title: Text(
                  item['title'],
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),

                trailing: const Icon(
                  Icons.arrow_forward_ios,
                  color: Color(0xFF5C6370),
                  size: 18,
                ),

                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => AnxietyDetailScreen(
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
