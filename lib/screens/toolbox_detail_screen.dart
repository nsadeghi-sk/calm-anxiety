import 'package:flutter/material.dart';

class ToolboxDetailScreen extends StatelessWidget {
  final String title;
  final String content;

  const ToolboxDetailScreen({
    super.key,
    required this.title,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: Text(title)),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Text(content, style: const TextStyle(fontSize: 17, height: 2)),
        ),
      ),
    );
  }
}
