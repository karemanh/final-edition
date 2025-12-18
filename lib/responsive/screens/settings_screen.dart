import 'package:flutter/material.dart';
import 'package:my_app/widgets/emergency_tab.dart';
import 'package:my_app/widgets/profile_tab.dart';
// تأكد أن هذه الملفات تحتوي على كلاسات بنفس الأسماء المذكورة بالأسفل
import '../widgets/medical_file_tab.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> with SingleTickerProviderStateMixin {
  late TabController _settingsTabController;

  @override
  void initState() {
    super.initState();
    _settingsTabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _settingsTabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red[700],
        title: const Text('الإعدادات', style: TextStyle(color: Colors.white)),
        bottom: TabBar(
          controller: _settingsTabController,
          tabs: const [
            Tab(text: 'الملف الشخصي'),
            Tab(text: 'الملف الطبي'),
            Tab(text: 'الطوارئ'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _settingsTabController,
        // تم إزالة كلمة const من هنا لحل خطأ non_constant_list_element
        children: [
          ProfileTab(),      
          MedicalFileTab(),  
          EmergencyTab(),    
        ],
      ),
    );
  }
}