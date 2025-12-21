import 'package:flutter/material.dart';
import 'login_page.dart';

class AccountTypePage extends StatelessWidget {
  const AccountTypePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // ✅ خلفية الصفحة بيضاء
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 30),

              // 🔴 شعار التطبيق (درع)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: Colors.redAccent,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.shield, color: Colors.white, size: 40),
              ),
              const SizedBox(height: 16),

              // 🔠 اسم التطبيق
              const Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: "Najdah ",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.redAccent,
                      ),
                    ),
                    TextSpan(
                      text: "نجدة",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                "اختر نوع الحساب / Choose Account Type",
                style: TextStyle(color: Colors.black54),
              ),
              const SizedBox(height: 30),

              // 🧍‍♀️ كرت المستخدم
              _buildAccountCard(
                context,
                titleEn: "User",
                titleAr: "مستخدم",
                color: Colors.blueAccent,
                icon: Icons.person_outline,
              ),
              const SizedBox(height: 20),

              // 🚑 كرت المسعف (باستخدام صورة paramedic.png)
              _buildAccountCard(
                context,
                titleEn: "Paramedic",
                titleAr: "مسعف",
                color: Colors.redAccent,
                imagePath: 'assets/images/paramedic.png', // ✅ صورتك الجديدة
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ✅ تصميم الكرت (يدعم الأيقونة أو الصورة)
  Widget _buildAccountCard(
    BuildContext context, {
    required String titleEn,
    required String titleAr,
    required Color color,
    IconData? icon,
    String? imagePath, // 👈 مضافة عشان نقدر نستخدم صورة بدل الأيقونة
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white, // ✅ خلفية الكرت بيضاء
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 10, spreadRadius: 2),
        ],
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 30,
            // ignore: deprecated_member_use
            backgroundColor: color.withOpacity(0.1),
            child: imagePath != null
                ? Image.asset(
                    imagePath,
                    width: 35,
                    height: 35,
                    fit: BoxFit.contain,
                  )
                : Icon(icon, color: color, size: 35),
          ),
          const SizedBox(height: 12),
          Text(
            titleAr,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.black54,
            ),
          ),
          Text(
            titleEn,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 45,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: color,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginPage()),
                );
              },
              child: const Text(
                "تسجيل الدخول",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}