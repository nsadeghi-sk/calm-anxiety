import 'package:flutter/material.dart';

class VideoScreen extends StatelessWidget {
  const VideoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('تنفس عمیق')),
        body: const Center(
          child: Text(
            'اینجا بعداً ویدیو یا یوتیوب قرار می‌گیرد',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
