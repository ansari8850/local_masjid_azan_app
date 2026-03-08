// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'مسجد كونكت';

  @override
  String get loginAsMasjid => 'تسجيل الدخول كمسجد';

  @override
  String get loginAsNamazi => 'تسجيل الدخول كمصلي';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get signup => 'إنشاء حساب';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get password => 'كلمة المرور';

  @override
  String get confirmPassword => 'تأكيد كلمة المرور';

  @override
  String get forgotPassword => 'نسيت كلمة المرور؟';

  @override
  String get otpVerification => 'التحقق من الرمز';

  @override
  String get enterOtp => 'أدخل الرمز المرسل إلى بريدك الإلكتروني';

  @override
  String get verify => 'تحقق';

  @override
  String get resendOtp => 'إعادة إرسال الرمز';

  @override
  String get fullName => 'الاسم الكامل';

  @override
  String get phoneNumber => 'رقم الهاتف';

  @override
  String get selectRole => 'اختر دورك';

  @override
  String get welcome => 'مرحباً';

  @override
  String get welcomeBack => 'مرحباً بعودتك';

  @override
  String get createAccount => 'إنشاء حساب';

  @override
  String get alreadyHaveAccount => 'لديك حساب بالفعل؟';

  @override
  String get dontHaveAccount => 'ليس لديك حساب؟';

  @override
  String get orContinueWith => 'أو تابع باستخدام';

  @override
  String get resetPassword => 'إعادة تعيين كلمة المرور';

  @override
  String get sendResetLink => 'إرسال رابط إعادة التعيين';

  @override
  String get enterEmail => 'أدخل عنوان بريدك الإلكتروني';

  @override
  String get dashboard => 'لوحة التحكم';

  @override
  String get home => 'الرئيسية';

  @override
  String get profile => 'الملف الشخصي';

  @override
  String get settings => 'الإعدادات';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get masjidName => 'اسم المسجد';

  @override
  String get address => 'العنوان';

  @override
  String get city => 'المدينة';

  @override
  String get sectType => 'المذهب';

  @override
  String get prayerMethod => 'طريقة حساب الصلاة';

  @override
  String get jamaatDelay => 'تأخير الجماعة (دقائق)';

  @override
  String get editProfile => 'تعديل الملف الشخصي';

  @override
  String get saveChanges => 'حفظ التغييرات';

  @override
  String get fajr => 'الفجر';

  @override
  String get dhuhr => 'الظهر';

  @override
  String get asr => 'العصر';

  @override
  String get maghrib => 'المغرب';

  @override
  String get isha => 'العشاء';

  @override
  String get jummah => 'الجمعة';

  @override
  String get sunrise => 'الشروق';

  @override
  String get tahajjud => 'التهجد';

  @override
  String get azanTime => 'وقت الأذان';

  @override
  String get iqamahTime => 'وقت الإقامة';

  @override
  String get managePrayerTimes => 'إدارة أوقات الصلاة';

  @override
  String get prayerTimes => 'أوقات الصلاة';

  @override
  String get announcements => 'الإعلانات';

  @override
  String get createAnnouncement => 'إنشاء إعلان';

  @override
  String get announcementTitle => 'العنوان';

  @override
  String get announcementDescription => 'الوصف';

  @override
  String get publish => 'نشر';

  @override
  String get events => 'الفعاليات';

  @override
  String get createEvent => 'إنشاء فعالية';

  @override
  String get eventName => 'اسم الفعالية';

  @override
  String get eventDate => 'تاريخ الفعالية';

  @override
  String get eventTime => 'وقت الفعالية';

  @override
  String get eventDescription => 'وصف الفعالية';

  @override
  String get upcomingEvents => 'الفعاليات القادمة';

  @override
  String get donations => 'التبرعات';

  @override
  String get createCampaign => 'إنشاء حملة';

  @override
  String get campaignName => 'اسم الحملة';

  @override
  String get targetAmount => 'المبلغ المستهدف';

  @override
  String get raisedAmount => 'المبلغ المجموع';

  @override
  String get donate => 'تبرع';

  @override
  String get donationProgress => 'تقدم التبرعات';

  @override
  String get followers => 'المتابعون';

  @override
  String followersCount(int count) {
    return '$count متابع';
  }

  @override
  String get follow => 'تابع';

  @override
  String get unfollow => 'إلغاء المتابعة';

  @override
  String get following => 'متابَع';

  @override
  String get nearbyMasjids => 'المساجد القريبة';

  @override
  String get searchMasjid => 'بحث عن مسجد';

  @override
  String get distance => 'المسافة';

  @override
  String get sect => 'المذهب';

  @override
  String get viewDetails => 'عرض التفاصيل';

  @override
  String get favouriteMasjid => 'المسجد المفضل';

  @override
  String get setAsFavourite => 'تعيين كمفضل';

  @override
  String get azanPlayer => 'مشغل الأذان';

  @override
  String get playAzan => 'تشغيل الأذان';

  @override
  String get stopAzan => 'إيقاف الأذان';

  @override
  String get selectAzan => 'اختيار الأذان';

  @override
  String get azanLibrary => 'مكتبة الأذان';

  @override
  String get uploadAzan => 'رفع صوت الأذان';

  @override
  String get attendance => 'الحضور';

  @override
  String get markAttendance => 'تسجيل الحضور';

  @override
  String get attendanceTracker => 'متتبع الحضور';

  @override
  String get weeklyStats => 'إحصائيات أسبوعية';

  @override
  String get monthlyStats => 'إحصائيات شهرية';

  @override
  String get streak => 'متتالي';

  @override
  String get totalPrayers => 'إجمالي الصلوات';

  @override
  String get prayersThisWeek => 'صلوات هذا الأسبوع';

  @override
  String get currentStreak => 'التتالي الحالي';

  @override
  String get feed => 'التغذية';

  @override
  String get masjidFeed => 'أخبار المسجد';

  @override
  String get noUpdates => 'لا توجد تحديثات حتى الآن';

  @override
  String azanIn(int minutes) {
    return 'الأذان بعد $minutes دقيقة';
  }

  @override
  String jamaatIn(int minutes) {
    return 'الجماعة بعد $minutes دقيقة';
  }

  @override
  String get todaysPrayerTimes => 'أوقات صلاة اليوم';

  @override
  String get nextPrayer => 'الصلاة القادمة';

  @override
  String get recentAnnouncements => 'أحدث الإعلانات';

  @override
  String get enableLocation => 'تفعيل الموقع';

  @override
  String get locationPermission => 'إذن الموقع';

  @override
  String get locationDescription => 'فعّل الموقع لاكتشاف المساجد القريبة';

  @override
  String get allowLocation => 'السماح بالوصول إلى الموقع';

  @override
  String get darkMode => 'الوضع الداكن';

  @override
  String get lightMode => 'الوضع الفاتح';

  @override
  String get systemDefault => 'افتراضي النظام';

  @override
  String get language => 'اللغة';

  @override
  String get theme => 'السمة';

  @override
  String get about => 'حول';

  @override
  String get version => 'الإصدار';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get termsOfService => 'شروط الخدمة';

  @override
  String get deleteAccount => 'حذف الحساب';

  @override
  String get noData => 'لا توجد بيانات متاحة';

  @override
  String get error => 'حدث خطأ ما';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get loading => 'جاري التحميل...';

  @override
  String get success => 'نجاح';

  @override
  String get cancel => 'إلغاء';

  @override
  String get confirm => 'تأكيد';

  @override
  String get delete => 'حذف';

  @override
  String get edit => 'تعديل';

  @override
  String get save => 'حفظ';

  @override
  String get search => 'بحث';

  @override
  String get close => 'إغلاق';

  @override
  String get back => 'رجوع';

  @override
  String get next => 'التالي';

  @override
  String get done => 'تم';

  @override
  String get skip => 'تخطي';

  @override
  String get seeAll => 'عرض الكل';

  @override
  String get days => 'أيام';
}
