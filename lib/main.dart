import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

// --- ملفاتك الأصلية ---
import 'responsive/paramedic_dashboard_page.dart'; // كودك اللي فيه "مرحباً بك"
import 'responsive/responder_login_screen.dart';   // صفحة دخول المسعف
import 'responsive/role_selection_screen.dart';    // صفحة اختيار الدور

// --- باقي الملفات الضرورية ---
import 'splash_screen.dart';
import 'user_login_screen.dart';
import 'app_scaffold.dart';
import 'providers/settings_provider.dart';
import 'providers/language_provider.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SettingsProvider()),
        ChangeNotifierProvider(create: (_) => LanguageProvider()),
      ],
      child: const EmergencyApp(),
    ),
  );
}

class EmergencyApp extends StatelessWidget {
  const EmergencyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final langProv = Provider.of<LanguageProvider>(context);
    
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Najda Emergency App',
      locale: langProv.locale,
      supportedLocales: const [Locale('ar'), Locale('en')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      // التطبيق يبدأ من السكرين تاعت اللوجو
      home: const SplashScreen(),

      // هاد هو "الدليل" اللي بيشغل كوداتك
      routes: {
        '/role_selection': (context) => const RoleSelectionScreen(),
        '/user_login': (context) => const UserLoginScreen(),
        '/responder_login': (context) => const ResponderLoginScreen(),
        
        // ربط مباشر بصفحتك الأصلية
        '/paramedic_dashboard': (context) => const ParamedicDashboard(), 
        
        '/home_tabs': (context) => const AppScaffold(),
      },
      
      // ثيم غامق عشان يلبق على تصميمك
      theme: ThemeData.dark().copyWith(
        primaryColor: Colors.red,
      ),
    );
  }
}