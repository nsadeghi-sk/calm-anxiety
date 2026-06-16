import 'package:flutter/material.dart';
import 'tracking_input_screen.dart';
import 'tracking_history_screen.dart';
import 'tracking_explanation_screen.dart';

class TrackingScreen extends StatefulWidget {
  const TrackingScreen({super.key});

  @override
  State<TrackingScreen> createState() => _TrackingScreenState();
}

class _TrackingScreenState extends State<TrackingScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _controller;

  @override
  void initState() {
    super.initState();

    _controller = TabController(length: 3, vsync: this, initialIndex: 0);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('مدیریت اضطراب'),
          bottom: TabBar(
            controller: _controller,
            tabs: const [
              Tab(text: 'ثبت'),
              Tab(text: 'تاریخچه'),
              Tab(text: 'توضیحات'),
            ],
          ),
        ),
        body: TabBarView(
          controller: _controller,
          children: const [
            TrackingInputScreen(),
            TrackingHistoryScreen(),
            TrackingExplanationScreen(),
          ],
        ),
      ),
    );
  }
}
