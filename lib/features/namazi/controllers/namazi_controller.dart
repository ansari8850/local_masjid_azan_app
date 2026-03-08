import 'package:get/get.dart';
import '../../../data/models/models.dart';
import '../../../data/services/mock_api_service.dart';
import '../../../data/services/storage_service.dart';
import '../../../data/services/location_service.dart';

/// Controller for Namazi user features
/// Enforces single-masjid follow rule and geofence-based auto-reset
class NamaziController extends GetxController {
  final MockApiService _api = MockApiService.instance;
  final LocationService _location = LocationService.instance;

  // ─── Observable State ───
  final RxList<MasjidModel> nearbyMasjids = <MasjidModel>[].obs;
  final Rx<MasjidModel?> selectedMasjid = Rx<MasjidModel?>(null);
  final RxList<AnnouncementModel> feed = <AnnouncementModel>[].obs;
  final RxList<EventModel> events = <EventModel>[].obs;
  final RxList<DonationModel> donations = <DonationModel>[].obs;
  final RxList<AchievementModel> achievements = <AchievementModel>[].obs;
  final RxList<NotificationModel> notifications = <NotificationModel>[].obs;
  final Rx<BankDetailsModel?> selectedMasjidBankDetails = Rx<BankDetailsModel?>(
    null,
  );
  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;
  final RxBool locationEnabled = false.obs;
  final RxBool isInsideGeofence = false.obs;
  final RxBool showDistanceWarning = false.obs;

  // Weekly prayer stats for dashboard
  final RxInt weeklyPrayerCount = 0.obs;
  final RxInt weeklyPrayerTarget = 35.obs; // 5 prayers x 7 days

  @override
  void onInit() {
    super.onInit();
    _loadSelectedMasjid();
    loadData();
    _startGeofenceMonitoring();
  }

  @override
  void onClose() {
    _location.stopMonitoring();
    super.onClose();
  }

  // ─── MASJID SELECTION (Single Follow Rule) ───

  /// Load saved selected masjid from storage
  void _loadSelectedMasjid() {
    final favId = StorageService.favouriteMasjidId;
    if (favId != null) {
      _loadMasjidById(favId);
    }
  }

  Future<void> _loadMasjidById(String id) async {
    final masjid = await _api.getMasjidById(id);
    selectedMasjid.value = masjid;
    if (masjid != null) {
      // Load bank details for selected masjid
      selectedMasjidBankDetails.value = await _api.getBankDetails(id);
    }
  }

  /// Select a masjid (automatically unselects previous one)
  /// This is the ONLY way to follow a masjid - enforces single-masjid rule
  Future<void> selectMasjid(String masjidId) async {
    // Unfollow previous masjid automatically
    final previousId = selectedMasjid.value?.id;
    if (previousId != null && previousId != masjidId) {
      selectedMasjid.value = null;
      selectedMasjidBankDetails.value = null;
    }

    // Save new selection
    await StorageService.setFavouriteMasjid(masjidId);
    final masjid = nearbyMasjids.firstWhereOrNull((m) => m.id == masjidId);
    selectedMasjid.value = masjid;

    // Load bank details
    selectedMasjidBankDetails.value = await _api.getBankDetails(masjidId);

    // Reset geofence warning
    showDistanceWarning.value = false;

    Get.snackbar(
      '✅ Masjid Selected',
      '${masjid?.name ?? 'Masjid'} is now your selected masjid',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  /// Remove selected masjid
  Future<void> removeMasjid() async {
    selectedMasjid.value = null;
    selectedMasjidBankDetails.value = null;
    await StorageService.clearFavouriteMasjid();
  }

  /// Check if a masjid is the currently selected one
  bool isSelected(String masjidId) => selectedMasjid.value?.id == masjidId;

  // ─── GEOFENCE MONITORING (1km auto-reset) ───

  void _startGeofenceMonitoring() {
    // Check distance every 30 seconds
    ever(selectedMasjid, (_) => _checkGeofence());
    // Also monitor location changes
    ever(_location.userLat, (_) => _checkGeofence());
  }

  void _checkGeofence() {
    final masjid = selectedMasjid.value;
    if (masjid == null) return;

    final isFar = _location.isUserFarFromMasjid(
      masjid.latitude,
      masjid.longitude,
      thresholdMeters: 1000,
    );

    if (isFar && !showDistanceWarning.value) {
      showDistanceWarning.value = true;
      // Auto-remove masjid
      removeMasjid();

      // Add notification
      notifications.insert(
        0,
        NotificationModel(
          id: 'notif_distance_${DateTime.now().millisecondsSinceEpoch}',
          title: 'Masjid Too Far',
          body:
              'You are no longer near your selected masjid. Please choose a nearby masjid.',
          type: NotificationType.nearbyMasjid,
        ),
      );

      Get.snackbar(
        '📍 Distance Alert',
        'You are no longer near your selected masjid. Please choose a nearby masjid.',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 5),
      );
    }

    // Check if inside 100m geofence for attendance
    isInsideGeofence.value = _location.isWithinGeofence(
      masjid.latitude,
      masjid.longitude,
      radiusMeters: 100,
    );
  }

  // ─── DATA LOADING ───

  Future<void> loadData() async {
    try {
      isLoading.value = true;
      error.value = '';

      // Load nearby masjids
      nearbyMasjids.value = await _api.getMasjids();

      // Load feed
      feed.value = await _api.getAnnouncements();

      // Load events
      events.value = await _api.getEvents();

      // Load donations
      donations.value = await _api.getDonations();

      // Load achievements
      achievements.value = await _api.getAchievements();

      // Load notifications
      notifications.value = await _api.getNotifications();

      // Set default favourite if none set
      if (selectedMasjid.value == null && nearbyMasjids.isNotEmpty) {
        selectedMasjid.value = nearbyMasjids.first;
        await StorageService.setFavouriteMasjid(nearbyMasjids.first.id);
        selectedMasjidBankDetails.value = await _api.getBankDetails(
          nearbyMasjids.first.id,
        );
      }

      // Set mock weekly prayers
      weeklyPrayerCount.value = 16;
    } catch (e) {
      error.value = 'Failed to load data';
    } finally {
      isLoading.value = false;
    }
  }

  /// Get prayer times for selected masjid
  List<Map<String, String>> get selectedPrayerTimes =>
      selectedMasjid.value?.prayerTimings.toList() ?? [];

  /// Get distance to a masjid
  double getDistanceToMasjid(MasjidModel masjid) {
    return _location.getDistanceInKm(masjid.latitude, masjid.longitude);
  }

  /// Sort nearby masjids by distance
  List<MasjidModel> get sortedNearbyMasjids {
    final list = List<MasjidModel>.from(nearbyMasjids);
    list.sort(
      (a, b) => getDistanceToMasjid(a).compareTo(getDistanceToMasjid(b)),
    );
    return list;
  }

  /// Mark notification as read
  void markNotificationRead(String id) {
    final index = notifications.indexWhere((n) => n.id == id);
    if (index != -1) {
      final n = notifications[index];
      notifications[index] = NotificationModel(
        id: n.id,
        title: n.title,
        body: n.body,
        type: n.type,
        createdAt: n.createdAt,
        isRead: true,
        masjidId: n.masjidId,
      );
    }
  }

  int get unreadNotificationCount =>
      notifications.where((n) => !n.isRead).length;
}
