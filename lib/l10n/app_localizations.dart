import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @settingsTitle.
  ///
  /// In ar, this message translates to:
  /// **'الإعدادات'**
  String get settingsTitle;

  /// No description provided for @profileTab.
  ///
  /// In ar, this message translates to:
  /// **'الملف الشخصي'**
  String get profileTab;

  /// No description provided for @emergencyTab.
  ///
  /// In ar, this message translates to:
  /// **'الطوارئ والطب'**
  String get emergencyTab;

  /// No description provided for @statsTab.
  ///
  /// In ar, this message translates to:
  /// **'الإحصائيات'**
  String get statsTab;

  /// No description provided for @welcomeBack.
  ///
  /// In ar, this message translates to:
  /// **'أهلاً بعودتك'**
  String get welcomeBack;

  /// No description provided for @logout.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الخروج'**
  String get logout;

  /// No description provided for @editProfile.
  ///
  /// In ar, this message translates to:
  /// **'تعديل الملف الشخصي'**
  String get editProfile;

  /// No description provided for @fullName.
  ///
  /// In ar, this message translates to:
  /// **'الاسم الكامل'**
  String get fullName;

  /// No description provided for @phone.
  ///
  /// In ar, this message translates to:
  /// **'رقم الهاتف'**
  String get phone;

  /// No description provided for @birthDate.
  ///
  /// In ar, this message translates to:
  /// **'تاريخ الميلاد'**
  String get birthDate;

  /// No description provided for @bloodType.
  ///
  /// In ar, this message translates to:
  /// **'فصيلة الدم'**
  String get bloodType;

  /// No description provided for @selectBloodType.
  ///
  /// In ar, this message translates to:
  /// **'اختر فصيلة الدم'**
  String get selectBloodType;

  /// No description provided for @cancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In ar, this message translates to:
  /// **'حفظ'**
  String get save;

  /// No description provided for @profileUpdatedSuccessfully.
  ///
  /// In ar, this message translates to:
  /// **'تم تحديث الملف الشخصي بنجاح.'**
  String get profileUpdatedSuccessfully;

  /// No description provided for @memberSince.
  ///
  /// In ar, this message translates to:
  /// **'عضو منذ {date}'**
  String memberSince(Object date);

  /// No description provided for @notProvided.
  ///
  /// In ar, this message translates to:
  /// **'غير محدد'**
  String get notProvided;

  /// No description provided for @verified.
  ///
  /// In ar, this message translates to:
  /// **'موثق'**
  String get verified;

  /// No description provided for @lastLogin.
  ///
  /// In ar, this message translates to:
  /// **'آخر تسجيل دخول'**
  String get lastLogin;

  /// No description provided for @share.
  ///
  /// In ar, this message translates to:
  /// **'مشاركة'**
  String get share;

  /// No description provided for @cannotMakeCall.
  ///
  /// In ar, this message translates to:
  /// **'لا يمكن إجراء المكالمة في الوقت الحالي'**
  String get cannotMakeCall;

  /// No description provided for @privacySecurity.
  ///
  /// In ar, this message translates to:
  /// **'الخصوصية والأمان'**
  String get privacySecurity;

  /// No description provided for @updatePassword.
  ///
  /// In ar, this message translates to:
  /// **'تغيير كلمة المرور'**
  String get updatePassword;

  /// No description provided for @updatePasswordSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'تغيير كلمة مرور الدخول لحسابك'**
  String get updatePasswordSubtitle;

  /// No description provided for @change.
  ///
  /// In ar, this message translates to:
  /// **'تغيير'**
  String get change;

  /// No description provided for @toggleFingerprint.
  ///
  /// In ar, this message translates to:
  /// **'بصمة الدخول'**
  String get toggleFingerprint;

  /// No description provided for @fingerprintSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'استخدام البصمة للدخول السريع'**
  String get fingerprintSubtitle;

  /// No description provided for @shareDataTitle.
  ///
  /// In ar, this message translates to:
  /// **'مشاركة بيانات الطوارئ'**
  String get shareDataTitle;

  /// No description provided for @shareDataSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'السماح بمشاركة البيانات الطبية مع المسعفين'**
  String get shareDataSubtitle;

  /// No description provided for @deleteAccount.
  ///
  /// In ar, this message translates to:
  /// **'حذف الحساب'**
  String get deleteAccount;

  /// No description provided for @deleteAccountSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'سيتم حذف بياناتك نهائياً من النظام'**
  String get deleteAccountSubtitle;

  /// No description provided for @delete.
  ///
  /// In ar, this message translates to:
  /// **'حذف'**
  String get delete;

  /// No description provided for @generalSettings.
  ///
  /// In ar, this message translates to:
  /// **'الإعدادات العامة'**
  String get generalSettings;

  /// No description provided for @language.
  ///
  /// In ar, this message translates to:
  /// **'اللغة'**
  String get language;

  /// No description provided for @arabic.
  ///
  /// In ar, this message translates to:
  /// **'العربية'**
  String get arabic;

  /// No description provided for @english.
  ///
  /// In ar, this message translates to:
  /// **'الإنجليزية'**
  String get english;

  /// No description provided for @toggleDarkMode.
  ///
  /// In ar, this message translates to:
  /// **'الوضع الداكن'**
  String get toggleDarkMode;

  /// No description provided for @darkModeSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'تفعيل الوضع الداكن لواجهة التطبيق'**
  String get darkModeSubtitle;

  /// No description provided for @shareApp.
  ///
  /// In ar, this message translates to:
  /// **'مشاركة التطبيق'**
  String get shareApp;

  /// No description provided for @shareAppSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'شارك تطبيق نجدة مع أصدقائك'**
  String get shareAppSubtitle;

  /// No description provided for @rateApp.
  ///
  /// In ar, this message translates to:
  /// **'تقييم التطبيق'**
  String get rateApp;

  /// No description provided for @rateAppSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'شاركنا رأيك في متجر التطبيقات'**
  String get rateAppSubtitle;

  /// No description provided for @rate.
  ///
  /// In ar, this message translates to:
  /// **'تقييم'**
  String get rate;

  /// No description provided for @emergencyContacts.
  ///
  /// In ar, this message translates to:
  /// **'جهات اتصال الطوارئ'**
  String get emergencyContacts;

  /// No description provided for @addEmergencyContact.
  ///
  /// In ar, this message translates to:
  /// **'إضافة جهة اتصال طوارئ'**
  String get addEmergencyContact;

  /// No description provided for @contactAddedSuccessfully.
  ///
  /// In ar, this message translates to:
  /// **'تم إضافة جهة الاتصال بنجاح'**
  String get contactAddedSuccessfully;

  /// No description provided for @add.
  ///
  /// In ar, this message translates to:
  /// **'إضافة'**
  String get add;

  /// No description provided for @medicalInformation.
  ///
  /// In ar, this message translates to:
  /// **'المعلومات الطبية'**
  String get medicalInformation;

  /// No description provided for @addMedicine.
  ///
  /// In ar, this message translates to:
  /// **'إضافة دواء/مرض مزمن'**
  String get addMedicine;

  /// No description provided for @medicineName.
  ///
  /// In ar, this message translates to:
  /// **'اسم الدواء/المرض'**
  String get medicineName;

  /// No description provided for @notes.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظات'**
  String get notes;

  /// No description provided for @medicineAddedSuccessfully.
  ///
  /// In ar, this message translates to:
  /// **'تم إضافة الدواء بنجاح'**
  String get medicineAddedSuccessfully;

  /// No description provided for @noNotes.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد ملاحظات'**
  String get noNotes;

  /// No description provided for @version.
  ///
  /// In ar, this message translates to:
  /// **'الإصدار'**
  String get version;

  /// No description provided for @privacyPolicy.
  ///
  /// In ar, this message translates to:
  /// **'سياسة الخصوصية'**
  String get privacyPolicy;

  /// No description provided for @aboutApp.
  ///
  /// In ar, this message translates to:
  /// **'حول التطبيق'**
  String get aboutApp;

  /// No description provided for @changePhoto.
  ///
  /// In ar, this message translates to:
  /// **'تغيير الصورة'**
  String get changePhoto;

  /// No description provided for @lastRequest.
  ///
  /// In ar, this message translates to:
  /// **'آخر طلب استغاثة'**
  String get lastRequest;

  /// No description provided for @avgResponseTime.
  ///
  /// In ar, this message translates to:
  /// **'متوسط وقت الاستجابة'**
  String get avgResponseTime;

  /// No description provided for @totalRequests.
  ///
  /// In ar, this message translates to:
  /// **'إجمالي طلبات الاستغاثة'**
  String get totalRequests;

  /// No description provided for @generalPerformance.
  ///
  /// In ar, this message translates to:
  /// **'الأداء العام'**
  String get generalPerformance;

  /// No description provided for @statsUsage.
  ///
  /// In ar, this message translates to:
  /// **'إحصائيات الاستخدام'**
  String get statsUsage;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
