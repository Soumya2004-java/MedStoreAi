import 'package:flutter/material.dart';

import 'ai_assistant_screen.dart';
import 'doctor_tab_screen.dart';
import 'health_tracker_screen.dart';
import 'home_screen.dart';
import 'medicine_list_screen.dart';
import '../widgets/app_bottom_nav.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key, this.initialIndex = 0});

  final int initialIndex;

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  late int _index;

  @override
  void initState() {
    super.initState();
    _index = widget.initialIndex.clamp(0, 4);
  }

  @override
  Widget build(BuildContext context) {
    final tabs = [
      HomeScreen(
        onOpenStore: () => setState(() => _index = 2),
        onSelectTab: (index) => setState(() => _index = index),
      ),
      const DoctorTabScreen(),
      const MedicineListScreen(),
      const HealthTrackerScreen(),
      const AiAssistantScreen(),
    ];

    return PopScope(
      canPop: _index == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _index != 0) {
          setState(() => _index = 0);
        }
      },
      child: Scaffold(
        body: IndexedStack(index: _index, children: tabs),
        bottomNavigationBar: AppBottomNav(
          currentIndex: _index,
          onSelected: (index) => setState(() => _index = index),
        ),
      ),
    );
  }
}
