import 'package:flutter/material.dart';
import 'package:my_app/l10n/app_localizations.dart';
import '../widgets/profile_tab.dart';
import '../widgets/emergency_tab.dart';
import '../widgets/stats_tab.dart';
import 'package:my_app/scaffold.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const ProfileTab(),
    const EmergencyTab(),
    const StatsTab(),
  ];

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l.settingsTitle),
        centerTitle: true,
        backgroundColor: Colors.red.shade700,
      ),
      body: IndexedStack(index: _selectedIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.person_outline),
            activeIcon: const Icon(Icons.person),
            label: l.profileTab,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.emergency_outlined),
            activeIcon: const Icon(Icons.emergency),
            label: l.emergencyTab,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.bar_chart_outlined),
            activeIcon: const Icon(Icons.bar_chart),
            label: l.statsTab,
          ),
        ],
      ),
    );
  }
}

class CustomScaffold extends StatelessWidget {
  final Widget body;
  final String? title; // 1. تأكد من وجود هذا السطر
  final Widget? bottomNavigationBar;
  final List<Widget>? actions;

  const CustomScaffold({
    super.key,
    required this.body, // هذا إجباري
    this.title, // 2. أضف هذا السطر هنا ليختفي الخطأ
    this.bottomNavigationBar,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
          title != null
              ? AppBar(title: Text(title!), centerTitle: true, actions: actions)
              : null,
      body: SafeArea(
        // السكرول الشامل لكل التطبيق
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(16.0),
          child: body,
        ),
      ),
      bottomNavigationBar: bottomNavigationBar,
    );
  }
}
