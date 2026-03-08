// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'मस्जिद कनेक्ट';

  @override
  String get loginAsMasjid => 'मस्जिद के रूप में लॉगिन करें';

  @override
  String get loginAsNamazi => 'नमाज़ी के रूप में लॉगिन करें';

  @override
  String get login => 'लॉगिन';

  @override
  String get signup => 'साइन अप';

  @override
  String get email => 'ईमेल';

  @override
  String get password => 'पासवर्ड';

  @override
  String get confirmPassword => 'पासवर्ड की पुष्टि करें';

  @override
  String get forgotPassword => 'पासवर्ड भूल गए?';

  @override
  String get otpVerification => 'ओटीपी सत्यापन';

  @override
  String get enterOtp => 'अपने ईमेल पर भेजा गया ओटीपी दर्ज करें';

  @override
  String get verify => 'सत्यापित करें';

  @override
  String get resendOtp => 'ओटीपी पुनः भेजें';

  @override
  String get fullName => 'पूरा नाम';

  @override
  String get phoneNumber => 'फ़ोन नंबर';

  @override
  String get selectRole => 'अपनी भूमिका चुनें';

  @override
  String get welcome => 'स्वागत है';

  @override
  String get welcomeBack => 'वापसी पर स्वागत है';

  @override
  String get createAccount => 'खाता बनाएं';

  @override
  String get alreadyHaveAccount => 'पहले से खाता है?';

  @override
  String get dontHaveAccount => 'खाता नहीं है?';

  @override
  String get orContinueWith => 'या इसके साथ जारी रखें';

  @override
  String get resetPassword => 'पासवर्ड रीसेट करें';

  @override
  String get sendResetLink => 'रीसेट लिंक भेजें';

  @override
  String get enterEmail => 'अपना ईमेल पता दर्ज करें';

  @override
  String get dashboard => 'डैशबोर्ड';

  @override
  String get home => 'होम';

  @override
  String get profile => 'प्रोफ़ाइल';

  @override
  String get settings => 'सेट‌िंग';

  @override
  String get notifications => 'सूचनाएं';

  @override
  String get logout => 'लॉगआउट';

  @override
  String get masjidName => 'मस्जिद का नाम';

  @override
  String get address => 'पता';

  @override
  String get city => 'शहर';

  @override
  String get sectType => 'मसलक';

  @override
  String get prayerMethod => 'नमाज गणना विधि';

  @override
  String get jamaatDelay => 'जमात विलंब (मिनट)';

  @override
  String get editProfile => 'प्रोफ़ाइल संपादित करें';

  @override
  String get saveChanges => 'बदलाव सहेजें';

  @override
  String get fajr => 'फज्र';

  @override
  String get dhuhr => 'ज़ुहर';

  @override
  String get asr => 'अस्र';

  @override
  String get maghrib => 'मग़रिब';

  @override
  String get isha => 'इशा';

  @override
  String get jummah => 'जुम्मा';

  @override
  String get sunrise => 'सूर्योदय';

  @override
  String get tahajjud => 'तहज्जुद';

  @override
  String get azanTime => 'अज़ान का समय';

  @override
  String get iqamahTime => 'इक़ामत का समय';

  @override
  String get managePrayerTimes => 'नमाज के समय प्रबंधित करें';

  @override
  String get prayerTimes => 'नमाज के समय';

  @override
  String get announcements => 'घोषणाएं';

  @override
  String get createAnnouncement => 'घोषणा बनाएं';

  @override
  String get announcementTitle => 'शीर्षक';

  @override
  String get announcementDescription => 'विवरण';

  @override
  String get publish => 'प्रकाशित करें';

  @override
  String get events => 'कार्यक्रम';

  @override
  String get createEvent => 'कार्यक्रम बनाएं';

  @override
  String get eventName => 'कार्यक्रम का नाम';

  @override
  String get eventDate => 'कार्यक्रम की तारीख';

  @override
  String get eventTime => 'कार्यक्रम का समय';

  @override
  String get eventDescription => 'कार्यक्रम का विवरण';

  @override
  String get upcomingEvents => 'आगामी कार्यक्रम';

  @override
  String get donations => 'दान';

  @override
  String get createCampaign => 'अभियान बनाएं';

  @override
  String get campaignName => 'अभियान का नाम';

  @override
  String get targetAmount => 'लक्ष्य राशि';

  @override
  String get raisedAmount => 'जुटाई गई राशि';

  @override
  String get donate => 'दान करें';

  @override
  String get donationProgress => 'दान प्रगति';

  @override
  String get followers => 'अनुयायी';

  @override
  String followersCount(int count) {
    return '$count अनुयायी';
  }

  @override
  String get follow => 'फ़ॉलो करें';

  @override
  String get unfollow => 'अनफ़ॉलो करें';

  @override
  String get following => 'फ़ॉलो कर रहे हैं';

  @override
  String get nearbyMasjids => 'आसपास की मस्जिदें';

  @override
  String get searchMasjid => 'मस्जिद खोजें';

  @override
  String get distance => 'दूरी';

  @override
  String get sect => 'मसलक';

  @override
  String get viewDetails => 'विवरण देखें';

  @override
  String get favouriteMasjid => 'पसंदीदा मस्जिद';

  @override
  String get setAsFavourite => 'पसंदीदा बनाएं';

  @override
  String get azanPlayer => 'अज़ान प्लेयर';

  @override
  String get playAzan => 'अज़ान चलाएं';

  @override
  String get stopAzan => 'अज़ान रोकें';

  @override
  String get selectAzan => 'अज़ान चुनें';

  @override
  String get azanLibrary => 'अज़ान लाइब्रेरी';

  @override
  String get uploadAzan => 'अज़ान ऑडियो अपलोड करें';

  @override
  String get attendance => 'उपस्थिति';

  @override
  String get markAttendance => 'उपस्थिति दर्ज करें';

  @override
  String get attendanceTracker => 'उपस्थिति ट्रैकर';

  @override
  String get weeklyStats => 'साप्ताहिक आंकड़े';

  @override
  String get monthlyStats => 'मासिक आंकड़े';

  @override
  String get streak => 'लगातार';

  @override
  String get totalPrayers => 'कुल नमाज़ें';

  @override
  String get prayersThisWeek => 'इस सप्ताह की नमाज़ें';

  @override
  String get currentStreak => 'वर्तमान लगातार';

  @override
  String get feed => 'फ़ीड';

  @override
  String get masjidFeed => 'मस्जिद फ़ीड';

  @override
  String get noUpdates => 'अभी तक कोई अपडेट नहीं';

  @override
  String azanIn(int minutes) {
    return 'अज़ान $minutes मिनट में';
  }

  @override
  String jamaatIn(int minutes) {
    return 'जमात $minutes मिनट में';
  }

  @override
  String get todaysPrayerTimes => 'आज की नमाज के समय';

  @override
  String get nextPrayer => 'अगली नमाज';

  @override
  String get recentAnnouncements => 'हाल की घोषणाएं';

  @override
  String get enableLocation => 'स्थान सक्षम करें';

  @override
  String get locationPermission => 'स्थान अनुमति';

  @override
  String get locationDescription =>
      'आसपास की मस्जिदें खोजने के लिए स्थान सक्षम करें';

  @override
  String get allowLocation => 'स्थान पहुंच की अनुमति दें';

  @override
  String get darkMode => 'डार्क मोड';

  @override
  String get lightMode => 'लाइट मोड';

  @override
  String get systemDefault => 'सिस्टम डिफ़ॉल्ट';

  @override
  String get language => 'भाषा';

  @override
  String get theme => 'थीम';

  @override
  String get about => 'के बारे में';

  @override
  String get version => 'संस्करण';

  @override
  String get privacyPolicy => 'गोपनीयता नीति';

  @override
  String get termsOfService => 'सेवा की शर्तें';

  @override
  String get deleteAccount => 'खाता हटाएं';

  @override
  String get noData => 'कोई डेटा उपलब्ध नहीं';

  @override
  String get error => 'कुछ गलत हुआ';

  @override
  String get retry => 'पुनः प्रयास करें';

  @override
  String get loading => 'लोड हो रहा है...';

  @override
  String get success => 'सफल';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get confirm => 'पुष्टि करें';

  @override
  String get delete => 'हटाएं';

  @override
  String get edit => 'संपादित करें';

  @override
  String get save => 'सहेजें';

  @override
  String get search => 'खोजें';

  @override
  String get close => 'बंद करें';

  @override
  String get back => 'वापस';

  @override
  String get next => 'अगला';

  @override
  String get done => 'पूर्ण';

  @override
  String get skip => 'छोड़ें';

  @override
  String get seeAll => 'सभी देखें';

  @override
  String get days => 'दिन';
}
