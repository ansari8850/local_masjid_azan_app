import '../models/models.dart';

/// Mock API service simulating backend responses
class MockApiService {
  MockApiService._();
  static final MockApiService instance = MockApiService._();

  // ─────────────────── MOCK USERS ───────────────────
  static final List<UserModel> _mockUsers = [
    UserModel(
      id: 'masjid_admin_1',
      fullName: 'Imam Abdullah',
      email: 'admin@masjidnoor.com',
      phone: '+919876543210',
      role: 'masjid',
      masjidId: 'masjid_1',
      createdAt: DateTime(2024, 1, 1),
    ),
    UserModel(
      id: 'namazi_1',
      fullName: 'Ahmed Khan',
      email: 'ahmed@email.com',
      phone: '+919876543211',
      role: 'namazi',
      followedMasjids: ['masjid_1', 'masjid_2'],
      favouriteMasjidId: 'masjid_1',
      createdAt: DateTime(2024, 2, 1),
    ),
  ];

  // ─────────────────── MOCK MASJIDS ───────────────────
  static final List<MasjidModel> _mockMasjids = [
    MasjidModel(
      id: 'masjid_1',
      name: 'Masjid-e-Noor',
      address: '123 Main Street, Sector 5',
      city: 'Mumbai',
      sectType: 'Hanafi',
      prayerMethod: 'University of Islamic Sciences, Karachi',
      jamaatDelay: 5,
      latitude: 19.0760,
      longitude: 72.8777,
      followersCount: 342,
      adminId: 'masjid_admin_1',
      phone: '+919876543210',
      description:
          'A beautiful masjid serving the community since 1985. We offer 5 daily prayers, Jummah prayers, and various Islamic education programs.',
      prayerTimings: PrayerTimingModel(
        fajrAzan: '05:15',
        fajrIqamah: '05:30',
        sunrise: '06:28',
        dhuhrAzan: '12:30',
        dhuhrIqamah: '12:45',
        asrAzan: '15:45',
        asrIqamah: '16:00',
        maghribAzan: '18:42',
        maghribIqamah: '18:47',
        ishaAzan: '20:00',
        ishaIqamah: '20:15',
        jummahAzan: '12:45',
        jummahIqamah: '13:00',
      ),
    ),
    MasjidModel(
      id: 'masjid_2',
      name: 'Jama Masjid Al-Falah',
      address: '456 Park Avenue, Block B',
      city: 'Mumbai',
      sectType: 'Hanafi',
      prayerMethod: 'Muslim World League',
      jamaatDelay: 10,
      latitude: 19.0820,
      longitude: 72.8850,
      followersCount: 567,
      adminId: 'masjid_admin_2',
      phone: '+919876543212',
      description:
          'One of the largest masjids in the area with capacity for 3000 worshippers.',
      prayerTimings: PrayerTimingModel(
        fajrAzan: '05:10',
        fajrIqamah: '05:25',
        sunrise: '06:28',
        dhuhrAzan: '12:25',
        dhuhrIqamah: '12:40',
        asrAzan: '15:40',
        asrIqamah: '15:55',
        maghribAzan: '18:42',
        maghribIqamah: '18:52',
        ishaAzan: '19:55',
        ishaIqamah: '20:10',
        jummahAzan: '12:50',
        jummahIqamah: '13:10',
      ),
    ),
    MasjidModel(
      id: 'masjid_3',
      name: 'Masjid-e-Ibrahim',
      address: '789 Lake Road, Colony 3',
      city: 'Mumbai',
      sectType: 'Shafi',
      prayerMethod: 'Egyptian General Authority',
      jamaatDelay: 7,
      latitude: 19.0700,
      longitude: 72.8700,
      followersCount: 198,
      adminId: 'masjid_admin_3',
      description: 'A peaceful masjid in a quiet neighborhood.',
      prayerTimings: PrayerTimingModel(
        fajrAzan: '05:12',
        fajrIqamah: '05:22',
        sunrise: '06:28',
        dhuhrAzan: '12:28',
        dhuhrIqamah: '12:38',
        asrAzan: '15:42',
        asrIqamah: '15:52',
        maghribAzan: '18:42',
        maghribIqamah: '18:49',
        ishaAzan: '19:58',
        ishaIqamah: '20:08',
      ),
    ),
    MasjidModel(
      id: 'masjid_4',
      name: 'Bilal Masjid',
      address: '321 Hill Street',
      city: 'Mumbai',
      sectType: 'Ahle Hadith',
      prayerMethod: 'Umm al-Qura University',
      jamaatDelay: 5,
      latitude: 19.0850,
      longitude: 72.8900,
      followersCount: 125,
      adminId: 'masjid_admin_4',
      prayerTimings: PrayerTimingModel(
        fajrAzan: '05:18',
        fajrIqamah: '05:28',
        sunrise: '06:28',
        dhuhrAzan: '12:32',
        dhuhrIqamah: '12:42',
        asrAzan: '15:48',
        asrIqamah: '15:58',
        maghribAzan: '18:42',
        maghribIqamah: '18:47',
        ishaAzan: '20:02',
        ishaIqamah: '20:12',
      ),
    ),
    MasjidModel(
      id: 'masjid_5',
      name: 'Masjid-e-Tawheed',
      address: '555 Garden Road',
      city: 'Mumbai',
      sectType: 'Deobandi',
      prayerMethod: 'University of Islamic Sciences, Karachi',
      jamaatDelay: 8,
      latitude: 19.0650,
      longitude: 72.8650,
      followersCount: 410,
      adminId: 'masjid_admin_5',
      prayerTimings: PrayerTimingModel(
        fajrAzan: '05:14',
        fajrIqamah: '05:24',
        sunrise: '06:28',
        dhuhrAzan: '12:30',
        dhuhrIqamah: '12:40',
        asrAzan: '15:44',
        asrIqamah: '15:54',
        maghribAzan: '18:42',
        maghribIqamah: '18:50',
        ishaAzan: '20:00',
        ishaIqamah: '20:10',
      ),
    ),
  ];

  // ─────────────────── MOCK ANNOUNCEMENTS ───────────────────
  static final List<AnnouncementModel> _mockAnnouncements = [
    AnnouncementModel(
      id: 'ann_1',
      masjidId: 'masjid_1',
      masjidName: 'Masjid-e-Noor',
      title: 'Jummah Timing Update',
      description:
          'Due to the change in season, Jummah prayer time has been updated to 1:00 PM. Please arrive early.',
      type: AnnouncementType.jummah,
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    AnnouncementModel(
      id: 'ann_2',
      masjidId: 'masjid_1',
      masjidName: 'Masjid-e-Noor',
      title: 'Bayan After Isha',
      description:
          'There will be a special bayan by Maulana Tariq Jameel after Isha prayer today. All brothers are requested to attend.',
      type: AnnouncementType.event,
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
    ),
    AnnouncementModel(
      id: 'ann_3',
      masjidId: 'masjid_2',
      masjidName: 'Jama Masjid Al-Falah',
      title: 'Quran Classes Starting',
      description:
          'New Quran classes for children will start from next Monday. Timing: After Asr prayer. Register at the masjid office.',
      type: AnnouncementType.general,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    AnnouncementModel(
      id: 'ann_4',
      masjidId: 'masjid_1',
      masjidName: 'Masjid-e-Noor',
      title: 'Ramadan Preparation',
      description:
          'Ramadan preparations are underway. Volunteers needed for iftar arrangements. Contact the masjid committee for details.',
      type: AnnouncementType.general,
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    AnnouncementModel(
      id: 'ann_5',
      masjidId: 'masjid_3',
      masjidName: 'Masjid-e-Ibrahim',
      title: 'Urgent: Roof Repair Needed',
      description:
          'The masjid roof needs urgent repair before monsoon. We need your generous donations. Target: ₹5,00,000.',
      type: AnnouncementType.urgent,
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
    ),
  ];

  // ─────────────────── MOCK EVENTS ───────────────────
  static final List<EventModel> _mockEvents = [
    EventModel(
      id: 'event_1',
      masjidId: 'masjid_1',
      masjidName: 'Masjid-e-Noor',
      title: 'Friday Jummah Prayer',
      description: 'Weekly Jummah prayer with khutbah by Imam Abdullah.',
      eventDate: _getNextFriday(),
      eventTime: '13:00',
      endTime: '14:00',
      type: EventType.jummah,
      isRecurring: true,
    ),
    EventModel(
      id: 'event_2',
      masjidId: 'masjid_1',
      masjidName: 'Masjid-e-Noor',
      title: 'Eid ul-Fitr Prayer',
      description:
          'Eid ul-Fitr prayer at the open ground. All brothers and sisters are welcome.',
      eventDate: DateTime.now().add(const Duration(days: 30)),
      eventTime: '07:30',
      endTime: '09:00',
      type: EventType.eidPrayer,
    ),
    EventModel(
      id: 'event_3',
      masjidId: 'masjid_2',
      masjidName: 'Jama Masjid Al-Falah',
      title: 'Ramadan Taraweeh',
      description:
          'Special Taraweeh prayers during Ramadan. Complete Quran recitation planned.',
      eventDate: DateTime.now().add(const Duration(days: 15)),
      eventTime: '20:30',
      endTime: '22:30',
      type: EventType.taraweeh,
      isRecurring: true,
    ),
    EventModel(
      id: 'event_4',
      masjidId: 'masjid_1',
      masjidName: 'Masjid-e-Noor',
      title: 'Youth Islamic Workshop',
      description:
          'A workshop for youth on the importance of Salat and building connection with Allah.',
      eventDate: DateTime.now().add(const Duration(days: 5)),
      eventTime: '16:00',
      endTime: '18:00',
      type: EventType.other,
    ),
    EventModel(
      id: 'event_5',
      masjidId: 'masjid_3',
      masjidName: 'Masjid-e-Ibrahim',
      title: 'Quran Hifz Competition',
      description:
          'Annual Quran Hifz competition for students. Register before the deadline.',
      eventDate: DateTime.now().add(const Duration(days: 10)),
      eventTime: '09:00',
      endTime: '13:00',
      type: EventType.other,
    ),
  ];

  // ─────────────────── MOCK DONATIONS ───────────────────
  static final List<DonationModel> _mockDonations = [
    DonationModel(
      id: 'donation_1',
      masjidId: 'masjid_1',
      masjidName: 'Masjid-e-Noor',
      title: 'Masjid Renovation Fund',
      description:
          'Help us renovate the masjid. We need to repair the roof, paint the walls, and install new AC units.',
      targetAmount: 500000,
      raisedAmount: 325000,
      isActive: true,
    ),
    DonationModel(
      id: 'donation_2',
      masjidId: 'masjid_1',
      masjidName: 'Masjid-e-Noor',
      title: 'Iftar Fund',
      description:
          'Contribute to the Ramadan Iftar fund. Daily iftar for 500+ people.',
      targetAmount: 200000,
      raisedAmount: 150000,
      isActive: true,
    ),
    DonationModel(
      id: 'donation_3',
      masjidId: 'masjid_2',
      masjidName: 'Jama Masjid Al-Falah',
      title: 'New Sound System',
      description:
          'Fundraising for a new high-quality sound system for the masjid.',
      targetAmount: 100000,
      raisedAmount: 87000,
      isActive: true,
    ),
    DonationModel(
      id: 'donation_4',
      masjidId: 'masjid_3',
      masjidName: 'Masjid-e-Ibrahim',
      title: 'Roof Repair Campaign',
      description: 'Emergency roof repair needed before monsoon.',
      targetAmount: 300000,
      raisedAmount: 45000,
      isActive: true,
    ),
  ];

  // ─────────────────── MOCK AZAN AUDIOS ───────────────────
  static final List<AzanAudioModel> _mockAzanAudios = [
    AzanAudioModel(
      id: 'azan_1',
      name: 'Makkah Azan',
      reciter: 'Sheikh Ali Mullah',
      audioUrl:
          'https://download.quranicaudio.com/quran/mishaari_raashid_al_3afaasee/001.mp3',
      duration: const Duration(minutes: 4, seconds: 30),
      isDefault: true,
    ),
    AzanAudioModel(
      id: 'azan_2',
      name: 'Madinah Azan',
      reciter: 'Sheikh Essam Bukhari',
      audioUrl:
          'https://download.quranicaudio.com/quran/mishaari_raashid_al_3afaasee/002.mp3',
      duration: const Duration(minutes: 4, seconds: 15),
    ),
    AzanAudioModel(
      id: 'azan_3',
      name: 'Beautiful Azan',
      reciter: 'Mishary Rashid Al Afasy',
      audioUrl:
          'https://download.quranicaudio.com/quran/mishaari_raashid_al_3afaasee/003.mp3',
      duration: const Duration(minutes: 3, seconds: 45),
    ),
    AzanAudioModel(
      id: 'azan_4',
      name: 'Classic Azan',
      reciter: 'Abdul Basit Abdul Samad',
      audioUrl:
          'https://download.quranicaudio.com/quran/mishaari_raashid_al_3afaasee/004.mp3',
      duration: const Duration(minutes: 4, seconds: 0),
    ),
    AzanAudioModel(
      id: 'azan_5',
      name: 'Default Azan',
      reciter: 'Standard',
      audioUrl:
          'https://download.quranicaudio.com/quran/mishaari_raashid_al_3afaasee/005.mp3',
      duration: const Duration(minutes: 3, seconds: 30),
    ),
  ];

  // ─────────────────── MOCK ATTENDANCE ───────────────────
  static List<AttendanceModel> generateMockAttendance(String userId) {
    final List<AttendanceModel> attendance = [];
    final prayers = ['Fajr', 'Dhuhr', 'Asr', 'Maghrib', 'Isha'];
    final now = DateTime.now();

    for (int day = 0; day < 30; day++) {
      final date = now.subtract(Duration(days: day));
      for (final prayer in prayers) {
        // Random attendance pattern
        final attended = (day + prayer.length) % 3 != 0;
        if (attended) {
          attendance.add(
            AttendanceModel(
              id: 'att_${day}_$prayer',
              userId: userId,
              masjidId: 'masjid_1',
              prayerName: prayer,
              date: date,
              attended: true,
              createdAt: date,
            ),
          );
        }
      }
    }
    return attendance;
  }

  // ─────────────────── API METHODS ───────────────────

  /// Simulate login
  Future<UserModel?> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 800));
    try {
      return _mockUsers.firstWhere((u) => u.email == email);
    } catch (_) {
      return null;
    }
  }

  /// Simulate signup
  Future<UserModel> signup({
    required String fullName,
    required String email,
    required String phone,
    required String password,
    required String role,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));
    final user = UserModel(
      id: 'user_${DateTime.now().millisecondsSinceEpoch}',
      fullName: fullName,
      email: email,
      phone: phone,
      role: role,
    );
    _mockUsers.add(user);
    return user;
  }

  /// Get all masjids
  Future<List<MasjidModel>> getMasjids() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return _mockMasjids;
  }

  /// Get masjid by ID
  Future<MasjidModel?> getMasjidById(String id) async {
    await Future.delayed(const Duration(milliseconds: 400));
    try {
      return _mockMasjids.firstWhere((m) => m.id == id);
    } catch (_) {
      return null;
    }
  }

  /// Simple distance calculation (rough meters)
  double _calculateDistance(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    final dx = lat1 - lat2;
    final dy = lon1 - lon2;
    return (dx * dx + dy * dy) * 111000;
  }

  /// Get nearby masjids (simulated with distance)
  Future<List<Map<String, dynamic>>> getNearbyMasjids(
    double lat,
    double lng,
  ) async {
    await Future.delayed(const Duration(milliseconds: 600));
    return _mockMasjids.map((m) {
      final distance = _calculateDistance(lat, lng, m.latitude, m.longitude);
      return {'masjid': m, 'distance': distance};
    }).toList()..sort(
      (a, b) => (a['distance'] as double).compareTo(b['distance'] as double),
    );
  }

  /// Get announcements
  Future<List<AnnouncementModel>> getAnnouncements({String? masjidId}) async {
    await Future.delayed(const Duration(milliseconds: 500));
    if (masjidId != null) {
      return _mockAnnouncements.where((a) => a.masjidId == masjidId).toList();
    }
    return _mockAnnouncements;
  }

  /// Get events
  Future<List<EventModel>> getEvents({String? masjidId}) async {
    await Future.delayed(const Duration(milliseconds: 500));
    if (masjidId != null) {
      return _mockEvents.where((e) => e.masjidId == masjidId).toList();
    }
    return _mockEvents;
  }

  /// Get donations
  Future<List<DonationModel>> getDonations({String? masjidId}) async {
    await Future.delayed(const Duration(milliseconds: 500));
    if (masjidId != null) {
      return _mockDonations.where((d) => d.masjidId == masjidId).toList();
    }
    return _mockDonations;
  }

  /// Get azan audios
  Future<List<AzanAudioModel>> getAzanAudios() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _mockAzanAudios;
  }

  /// Get attendance for user
  Future<List<AttendanceModel>> getAttendance(String userId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return generateMockAttendance(userId);
  }

  /// Get attendance stats
  Future<AttendanceStats> getAttendanceStats(String userId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final attendance = generateMockAttendance(userId);

    final prayerCounts = <String, int>{};
    final prayerStreaks = <String, int>{};
    for (final prayer in ['Fajr', 'Dhuhr', 'Asr', 'Maghrib', 'Isha']) {
      prayerCounts[prayer] = attendance
          .where((a) => a.prayerName == prayer)
          .length;
      int streak = 0;
      for (int i = 0; i < 30; i++) {
        final date = DateTime.now().subtract(Duration(days: i));
        final found = attendance.any(
          (a) =>
              a.prayerName == prayer &&
              a.date.day == date.day &&
              a.date.month == date.month,
        );
        if (found) {
          streak++;
        } else {
          break;
        }
      }
      prayerStreaks[prayer] = streak;
    }

    return AttendanceStats(
      totalPrayers: 150,
      attendedPrayers: attendance.length,
      currentStreak: 8,
      longestStreak: 15,
      prayerCounts: prayerCounts,
      prayerStreaks: prayerStreaks,
    );
  }

  // ─────────────────── BANK DETAILS ───────────────────
  static final Map<String, BankDetailsModel> _mockBankDetails = {
    'masjid_1': BankDetailsModel(
      id: 'bank_1',
      masjidId: 'masjid_1',
      bankName: 'State Bank of India',
      accountHolderName: 'Masjid-e-Noor Trust',
      accountNumber: '31245678901234',
      ifscCode: 'SBIN0001234',
      upiId: 'masjidenoor@sbi',
    ),
    'masjid_2': BankDetailsModel(
      id: 'bank_2',
      masjidId: 'masjid_2',
      bankName: 'Bank of Baroda',
      accountHolderName: 'Al-Falah Masjid Committee',
      accountNumber: '98765432109876',
      ifscCode: 'BARB0DBFALH',
      upiId: 'alfalahmasjid@bob',
    ),
  };

  /// Get bank details for a masjid
  Future<BankDetailsModel?> getBankDetails(String masjidId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _mockBankDetails[masjidId];
  }

  /// Save bank details
  Future<void> saveBankDetails(BankDetailsModel details) async {
    await Future.delayed(const Duration(milliseconds: 500));
    _mockBankDetails[details.masjidId] = details;
  }

  // ─────────────────── ACHIEVEMENTS ───────────────────
  Future<List<AchievementModel>> getAchievements() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return [
      AchievementModel(
        id: 'ach_1',
        title: 'First Prayer',
        description: 'Mark your first prayer attendance',
        icon: '🤲',
        type: AchievementType.firstPrayer,
        targetValue: 1,
        currentValue: 1,
        isUnlocked: true,
        unlockedAt: DateTime.now().subtract(const Duration(days: 20)),
      ),
      AchievementModel(
        id: 'ach_2',
        title: '7 Day Streak',
        description: 'Pray for 7 consecutive days',
        icon: '🔥',
        type: AchievementType.streakDays,
        targetValue: 7,
        currentValue: 7,
        isUnlocked: true,
        unlockedAt: DateTime.now().subtract(const Duration(days: 10)),
      ),
      AchievementModel(
        id: 'ach_3',
        title: '30 Day Streak',
        description: 'Pray for 30 consecutive days',
        icon: '⭐',
        type: AchievementType.streakDays,
        targetValue: 30,
        currentValue: 8,
      ),
      AchievementModel(
        id: 'ach_4',
        title: '100 Prayers',
        description: 'Complete 100 prayers total',
        icon: '💯',
        type: AchievementType.totalPrayers,
        targetValue: 100,
        currentValue: 68,
      ),
      AchievementModel(
        id: 'ach_5',
        title: 'Fajr Champion',
        description: '10-day Fajr streak',
        icon: '🌅',
        type: AchievementType.fajrStreak,
        targetValue: 10,
        currentValue: 5,
      ),
    ];
  }

  // ─────────────────── NOTIFICATIONS ───────────────────
  Future<List<NotificationModel>> getNotifications() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return [
      NotificationModel(
        id: 'notif_1',
        title: 'Azan Reminder',
        body: 'Dhuhr azan in 10 minutes',
        type: NotificationType.azanReminder,
        createdAt: DateTime.now().subtract(const Duration(minutes: 5)),
      ),
      NotificationModel(
        id: 'notif_2',
        title: 'Jamaat Reminder',
        body: 'Asr jamaat at Masjid-e-Noor in 15 minutes',
        type: NotificationType.jamaatReminder,
        masjidId: 'masjid_1',
        createdAt: DateTime.now().subtract(const Duration(hours: 1)),
      ),
      NotificationModel(
        id: 'notif_3',
        title: 'New Announcement',
        body: 'Masjid-e-Noor posted a new announcement',
        type: NotificationType.announcement,
        masjidId: 'masjid_1',
        createdAt: DateTime.now().subtract(const Duration(hours: 3)),
      ),
      NotificationModel(
        id: 'notif_4',
        title: '🏆 Achievement Unlocked!',
        body: 'You completed a 7-day prayer streak!',
        type: NotificationType.achievement,
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
        isRead: true,
      ),
    ];
  }

  static DateTime _getNextFriday() {
    var now = DateTime.now();
    var daysUntilFriday = DateTime.friday - now.weekday;
    if (daysUntilFriday <= 0) daysUntilFriday += 7;
    return now.add(Duration(days: daysUntilFriday));
  }
}
