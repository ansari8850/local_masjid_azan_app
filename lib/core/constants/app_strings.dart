/// App-wide string constants
class AppStrings {
  AppStrings._();

  static const String appName = 'Masjid Connect';
  static const String appTagline = 'Your Digital Connection to the Masjid';

  // Hive Box Names
  static const String userBox = 'user_box';
  static const String settingsBox = 'settings_box';
  static const String attendanceBox = 'attendance_box';
  static const String favouritesBox = 'favourites_box';
  static const String cacheBox = 'cache_box';

  // Hive Keys
  static const String isLoggedIn = 'is_logged_in';
  static const String userRole = 'user_role';
  static const String userId = 'user_id';
  static const String userToken = 'user_token';
  static const String themeMode = 'theme_mode';
  static const String languageCode = 'language_code';
  static const String isFirstLaunch = 'is_first_launch';
  static const String favouriteMasjidId = 'favourite_masjid_id';

  // Roles
  static const String roleMasjid = 'masjid';
  static const String roleNamazi = 'namazi';

  // Sect Types
  static const List<String> sectTypes = [
    'Hanafi',
    'Shafi',
    'Maliki',
    'Hanbali',
    'Ahle Hadith',
    'Deobandi',
    'Barelvi',
    'Other',
  ];

  // Prayer Calculation Methods
  static const List<String> prayerMethods = [
    'Muslim World League',
    'Islamic Society of North America',
    'Egyptian General Authority',
    'Umm al-Qura University',
    'University of Islamic Sciences, Karachi',
    'Institute of Geophysics, University of Tehran',
    'Gulf Region',
    'Kuwait',
    'Qatar',
    'Majlis Ugama Islam Singapura',
    'Custom',
  ];

  // Prayer Names
  static const List<String> prayerNames = [
    'Fajr',
    'Dhuhr',
    'Asr',
    'Maghrib',
    'Isha',
  ];

  // Azan Audio Names
  static const List<String> azanAudioNames = [
    'Makkah Azan - Sheikh Ali Mullah',
    'Madinah Azan - Sheikh Essam Bukhari',
    'Mishary Rashid Al Afasy',
    'Abdul Basit Abdul Samad',
    'Default Azan',
  ];

  // Dummy Azan Audio URLs (for mock)
  static const List<String> azanAudioUrls = [
    'https://download.quranicaudio.com/quran/mishaari_raashid_al_3afaasee/001.mp3',
    'https://download.quranicaudio.com/quran/mishaari_raashid_al_3afaasee/002.mp3',
    'https://download.quranicaudio.com/quran/mishaari_raashid_al_3afaasee/003.mp3',
    'https://download.quranicaudio.com/quran/mishaari_raashid_al_3afaasee/004.mp3',
    'https://download.quranicaudio.com/quran/mishaari_raashid_al_3afaasee/005.mp3',
  ];
}
