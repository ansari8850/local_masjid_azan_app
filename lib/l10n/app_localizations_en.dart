// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Masjid Connect';

  @override
  String get loginAsMasjid => 'Login as Masjid';

  @override
  String get loginAsNamazi => 'Login as Namazi';

  @override
  String get login => 'Login';

  @override
  String get signup => 'Sign Up';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get confirmPassword => 'Confirm Password';

  @override
  String get forgotPassword => 'Forgot Password?';

  @override
  String get otpVerification => 'OTP Verification';

  @override
  String get enterOtp => 'Enter the OTP sent to your email';

  @override
  String get verify => 'Verify';

  @override
  String get resendOtp => 'Resend OTP';

  @override
  String get fullName => 'Full Name';

  @override
  String get phoneNumber => 'Phone Number';

  @override
  String get selectRole => 'Select Your Role';

  @override
  String get welcome => 'Welcome';

  @override
  String get welcomeBack => 'Welcome Back';

  @override
  String get createAccount => 'Create Account';

  @override
  String get alreadyHaveAccount => 'Already have an account?';

  @override
  String get dontHaveAccount => 'Don\'t have an account?';

  @override
  String get orContinueWith => 'Or continue with';

  @override
  String get resetPassword => 'Reset Password';

  @override
  String get sendResetLink => 'Send Reset Link';

  @override
  String get enterEmail => 'Enter your email address';

  @override
  String get dashboard => 'Dashboard';

  @override
  String get home => 'Home';

  @override
  String get profile => 'Profile';

  @override
  String get settings => 'Settings';

  @override
  String get notifications => 'Notifications';

  @override
  String get logout => 'Logout';

  @override
  String get masjidName => 'Masjid Name';

  @override
  String get address => 'Address';

  @override
  String get city => 'City';

  @override
  String get sectType => 'Sect Type';

  @override
  String get prayerMethod => 'Prayer Calculation Method';

  @override
  String get jamaatDelay => 'Jamaat Delay (minutes)';

  @override
  String get editProfile => 'Edit Profile';

  @override
  String get saveChanges => 'Save Changes';

  @override
  String get fajr => 'Fajr';

  @override
  String get dhuhr => 'Dhuhr';

  @override
  String get asr => 'Asr';

  @override
  String get maghrib => 'Maghrib';

  @override
  String get isha => 'Isha';

  @override
  String get jummah => 'Jummah';

  @override
  String get sunrise => 'Sunrise';

  @override
  String get tahajjud => 'Tahajjud';

  @override
  String get azanTime => 'Azan Time';

  @override
  String get iqamahTime => 'Iqamah Time';

  @override
  String get managePrayerTimes => 'Manage Prayer Times';

  @override
  String get prayerTimes => 'Prayer Times';

  @override
  String get announcements => 'Announcements';

  @override
  String get createAnnouncement => 'Create Announcement';

  @override
  String get announcementTitle => 'Title';

  @override
  String get announcementDescription => 'Description';

  @override
  String get publish => 'Publish';

  @override
  String get events => 'Events';

  @override
  String get createEvent => 'Create Event';

  @override
  String get eventName => 'Event Name';

  @override
  String get eventDate => 'Event Date';

  @override
  String get eventTime => 'Event Time';

  @override
  String get eventDescription => 'Event Description';

  @override
  String get upcomingEvents => 'Upcoming Events';

  @override
  String get donations => 'Donations';

  @override
  String get createCampaign => 'Create Campaign';

  @override
  String get campaignName => 'Campaign Name';

  @override
  String get targetAmount => 'Target Amount';

  @override
  String get raisedAmount => 'Raised Amount';

  @override
  String get donate => 'Donate';

  @override
  String get donationProgress => 'Donation Progress';

  @override
  String get followers => 'Followers';

  @override
  String followersCount(int count) {
    return '$count Followers';
  }

  @override
  String get follow => 'Follow';

  @override
  String get unfollow => 'Unfollow';

  @override
  String get following => 'Following';

  @override
  String get nearbyMasjids => 'Nearby Masjids';

  @override
  String get searchMasjid => 'Search Masjid';

  @override
  String get distance => 'Distance';

  @override
  String get sect => 'Sect';

  @override
  String get viewDetails => 'View Details';

  @override
  String get favouriteMasjid => 'Favourite Masjid';

  @override
  String get setAsFavourite => 'Set as Favourite';

  @override
  String get azanPlayer => 'Azan Player';

  @override
  String get playAzan => 'Play Azan';

  @override
  String get stopAzan => 'Stop Azan';

  @override
  String get selectAzan => 'Select Azan';

  @override
  String get azanLibrary => 'Azan Library';

  @override
  String get uploadAzan => 'Upload Azan Audio';

  @override
  String get attendance => 'Attendance';

  @override
  String get markAttendance => 'Mark Attendance';

  @override
  String get attendanceTracker => 'Attendance Tracker';

  @override
  String get weeklyStats => 'Weekly Stats';

  @override
  String get monthlyStats => 'Monthly Stats';

  @override
  String get streak => 'Streak';

  @override
  String get totalPrayers => 'Total Prayers';

  @override
  String get prayersThisWeek => 'Prayers This Week';

  @override
  String get currentStreak => 'Current Streak';

  @override
  String get feed => 'Feed';

  @override
  String get masjidFeed => 'Masjid Feed';

  @override
  String get noUpdates => 'No updates yet';

  @override
  String azanIn(int minutes) {
    return 'Azan in $minutes minutes';
  }

  @override
  String jamaatIn(int minutes) {
    return 'Jamaat in $minutes minutes';
  }

  @override
  String get todaysPrayerTimes => 'Today\'s Prayer Times';

  @override
  String get nextPrayer => 'Next Prayer';

  @override
  String get recentAnnouncements => 'Recent Announcements';

  @override
  String get enableLocation => 'Enable Location';

  @override
  String get locationPermission => 'Location Permission';

  @override
  String get locationDescription =>
      'Enable location to discover nearby masjids';

  @override
  String get allowLocation => 'Allow Location Access';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get lightMode => 'Light Mode';

  @override
  String get systemDefault => 'System Default';

  @override
  String get language => 'Language';

  @override
  String get theme => 'Theme';

  @override
  String get about => 'About';

  @override
  String get version => 'Version';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get deleteAccount => 'Delete Account';

  @override
  String get noData => 'No data available';

  @override
  String get error => 'Something went wrong';

  @override
  String get retry => 'Retry';

  @override
  String get loading => 'Loading...';

  @override
  String get success => 'Success';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirm => 'Confirm';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get save => 'Save';

  @override
  String get search => 'Search';

  @override
  String get close => 'Close';

  @override
  String get back => 'Back';

  @override
  String get next => 'Next';

  @override
  String get done => 'Done';

  @override
  String get skip => 'Skip';

  @override
  String get seeAll => 'See All';

  @override
  String get days => 'days';
}
