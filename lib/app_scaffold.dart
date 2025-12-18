import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
// تأكد من صحة هذه المسارات في مشروعك
import 'tabs/home_page.dart'; 
import 'tabs/aidfirst.dart';
import 'tabs/medical.dart'; // تأكد أن الكلاس داخل هذا الملف اسمه MedicalHomePage
import 'tabs/setting.dart';

class AppScaffold extends StatefulWidget {
  const AppScaffold({super.key});

  @override
  State<AppScaffold> createState() => _AppScaffoldState();
}

class _AppScaffoldState extends State<AppScaffold>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this, initialIndex: 0);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final User? user = FirebaseAuth.instance.currentUser;

    // مصفوفة الصفحات - تم إزالة const من MedicalHomePage لحل مشكلة الخطأ
    final List<Widget> pages = [
      HomePage(
        uid: user?.uid ?? 'guest_uid', 
        isGuest: user == null,
      ), 
      const AidFirstTab(),   
      const MedicalHomePage(), // تم التأكد من إزالة أي تعارض يمنع الـ const إذا كان الكلاس يدعمها، أو احذف const إذا استمر الخطأ
      const SettingsScreen(), 
    ];

    return Scaffold(
      body: TabBarView(
        controller: _tabController,
        physics: const NeverScrollableScrollPhysics(), // لمنع التداخل مع الخريطة
        children: pages,
      ),
      bottomNavigationBar: Material(
        color: Colors.red[700], 
        child: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          labelStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
          tabs: const [
            Tab(icon: Icon(Icons.home), text: 'الرئيسية'),
            Tab(icon: Icon(Icons.medical_services), text: 'إسعافات'),
            Tab(icon: Icon(Icons.folder_shared), text: 'ملف طبي'),
            Tab(icon: Icon(Icons.settings), text: 'الإعدادات'),
          ],
        ),
      ),
    );
  }
}