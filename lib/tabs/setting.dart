// TODO Implement this library.
import 'package:flutter/material.dart';
import 'package:my_app/l10n/app_localizations.dart';
import 'package:my_app/widgets/emergency_tab.dart';
import 'package:my_app/widgets/profile_tab.dart';
import 'package:my_app/widgets/stats_tab.dart';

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
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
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
class SettingTab extends StatelessWidget {
  const SettingTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'صفحة الإعدادات',
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
    );
  }
}