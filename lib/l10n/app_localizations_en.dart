// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get profileTab => 'الملف الشخصي';

  @override
  String get emergencyTab => 'الطوارئ والطب';

  @override
  String get statsTab => 'الإحصائيات';

  @override
  String get welcomeBack => 'أهلاً بعودتك';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get editProfile => 'تعديل الملف الشخصي';

  @override
  String get fullName => 'الاسم الكامل';

  @override
  String get phone => 'رقم الهاتف';

  @override
  String get birthDate => 'تاريخ الميلاد';

  @override
  String get bloodType => 'فصيلة الدم';

  @override
  String get selectBloodType => 'اختر فصيلة الدم';

  @override
  String get cancel => 'إلغاء';

  @override
  String get save => 'حفظ';

  @override
  String get profileUpdatedSuccessfully => 'تم تحديث الملف الشخصي بنجاح.';

  @override
  String memberSince(Object date) {
    return 'عضو منذ $date';
  }

  @override
  String get notProvided => 'غير محدد';

  @override
  String get verified => 'موثق';

  @override
  String get lastLogin => 'آخر تسجيل دخول';

  @override
  String get share => 'مشاركة';

  @override
  String get cannotMakeCall => 'Cannot make the call at the moment';

  @override
  String get privacySecurity => 'الخصوصية والأمان';

  @override
  String get updatePassword => 'تغيير كلمة المرور';

  @override
  String get updatePasswordSubtitle => 'تغيير كلمة مرور الدخول لحسابك';

  @override
  String get change => 'تغيير';

  @override
  String get toggleFingerprint => 'بصمة الدخول';

  @override
  String get fingerprintSubtitle => 'استخدام البصمة للدخول السريع';

  @override
  String get shareDataTitle => 'مشاركة بيانات الطوارئ';

  @override
  String get shareDataSubtitle => 'السماح بمشاركة البيانات الطبية مع المسعفين';

  @override
  String get deleteAccount => 'حذف الحساب';

  @override
  String get deleteAccountSubtitle => 'سيتم حذف بياناتك نهائياً من النظام';

  @override
  String get delete => 'حذف';

  @override
  String get generalSettings => 'الإعدادات العامة';

  @override
  String get language => 'اللغة';

  @override
  String get arabic => 'العربية';

  @override
  String get english => 'الإنجليزية';

  @override
  String get toggleDarkMode => 'الوضع الداكن';

  @override
  String get darkModeSubtitle => 'تفعيل الوضع الداكن لواجهة التطبيق';

  @override
  String get shareApp => 'مشاركة التطبيق';

  @override
  String get shareAppSubtitle => 'شارك تطبيق نجدة مع أصدقائك';

  @override
  String get rateApp => 'تقييم التطبيق';

  @override
  String get rateAppSubtitle => 'شاركنا رأيك في متجر التطبيقات';

  @override
  String get rate => 'تقييم';

  @override
  String get emergencyContacts => 'Emergency Contacts';

  @override
  String get addEmergencyContact => 'Add Emergency Contact';

  @override
  String get contactAddedSuccessfully => 'Contact added successfully';

  @override
  String get add => 'Add';

  @override
  String get medicalInformation => 'Medical Information';

  @override
  String get addMedicine => 'Add Medicine/Chronic Illness';

  @override
  String get medicineName => 'Medicine/Illness Name';

  @override
  String get notes => 'Notes';

  @override
  String get medicineAddedSuccessfully => 'Medicine added successfully';

  @override
  String get noNotes => 'No Notes';

  @override
  String get version => 'الإصدار';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get aboutApp => 'حول التطبيق';

  @override
  String get changePhoto => 'Change Photo';

  @override
  String get lastRequest => 'Last Request';

  @override
  String get avgResponseTime => 'Average Response Time';

  @override
  String get totalRequests => 'Total Requests';

  @override
  String get generalPerformance => 'General Performance';

  @override
  String get statsUsage => 'Usage Stats';
}
