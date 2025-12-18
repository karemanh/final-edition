import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
// استيراد حزم الترجمة (مهم جداً)
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/app_localizations.dart'; 

import 'app_scaffold.dart';
import 'responsive/screens/settings_screen.dart';
import 'responsive/role_selection_screen.dart';
import 'user_login_screen.dart';
import 'splash_screen.dart';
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
      
      // إعدادات اللغة (هذا الجزء هو الحل للشاشة الحمراء)
      locale: langProv.locale,
      supportedLocales: const [
        Locale('ar'), // العربية
        Locale('en'), // الإنجليزية
      ],
      localizationsDelegates: const [
        AppLocalizations.delegate, // استدعاء الملف المولد تلقائياً
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      // الشاشة الأولى
      home: const SplashScreen(),

      // تعريف المسارات
      routes: {
        '/role_selection': (context) => const RoleSelectionScreen(),
        '/user_login': (context) => const UserLoginScreen(),
        '/settings': (context) => const SettingsScreen(),
        '/home_tabs': (context) => const AppScaffold(),
      },
      
      // معالج الأخطاء لمنع ظهور الشاشة الحمراء للمستخدم
      builder: (context, widget) {
        ErrorWidget.builder = (FlutterErrorDetails details) {
          return const Material(
            child: Center(
              child: Text("جاري تحميل البيانات..."),
            ),
          );
        };
        return widget!;
      },
    );
  }
}