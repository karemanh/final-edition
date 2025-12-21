// lib/choose_account_type_page.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'responder_login_screen.dart'; // استيراد صفحة الدخول

class ChooseAccountTypePage extends StatelessWidget {
  const ChooseAccountTypePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // الشعار (Shield)
              Container(
                width: 85, height: 85,
                decoration: BoxDecoration(
                  color: Colors.red.shade100.withOpacity(0.3),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(color: Colors.red.withOpacity(0.4), blurRadius: 15, offset: const Offset(0, 5)),
                  ],
                ),
                child: Center(child: Image.asset('assets/images/shield.png', height: 40, errorBuilder: (c, e, s) => const Icon(Icons.shield, color: Colors.red, size: 40))),
              ),
              const SizedBox(height: 15),
              // العنوان
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  children: [
                    TextSpan(text: "Najdah ", style: GoogleFonts.poppins(fontWeight: FontWeight.w900, color: Colors.red.shade700, fontSize: 22)),
                    TextSpan(text: "نجدة", style: GoogleFonts.cairo(fontWeight: FontWeight.bold, color: Colors.black, fontSize: 20)),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              // بطاقة المسعف (التي ستقوم بالنقل لصفحة الدخول)
              buildAccountCard(
                context,
                titleAr: "مسعف",
                titleEn: "Paramedic",
                color: Colors.red,
                imagePath: 'assets/images/paramedic.png',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ResponderLoginScreen()),
                  );
                },
              ),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildAccountCard(BuildContext context, {required String titleAr, required String titleEn, required Color color, String? imagePath, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 350,
        padding: const EdgeInsets.symmetric(vertical: 35, horizontal: 25),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.15), blurRadius: 20, offset: const Offset(0, 6))],
        ),
        child: Column(
          children: [
            Container(
              width: 65, height: 65,
              decoration: BoxDecoration(color: Colors.grey.shade100, shape: BoxShape.circle),
              child: Center(child: Image.asset(imagePath!, height: 35, errorBuilder: (c, e, s) => const Icon(Icons.medical_services, size: 35))),
            ),
            const SizedBox(height: 12),
            Text(titleAr, style: GoogleFonts.cairo(fontSize: 17, fontWeight: FontWeight.w600, color: Colors.grey[700])),
            Text(titleEn, style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.black87)),
            const SizedBox(height: 15),
            Container(
              width: 240, height: 45,
              decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(10)),
              child: Center(child: Text("تسجيل الدخول", style: GoogleFonts.cairo(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold))),
            ),
          ],
        ),
      ),
    );
  }
}