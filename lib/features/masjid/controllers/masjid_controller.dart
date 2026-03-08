import 'package:get/get.dart';
import '../../../data/models/models.dart';
import '../../../data/services/mock_api_service.dart';

/// Controller for masjid admin dashboard and management
class MasjidController extends GetxController {
  final MockApiService _api = MockApiService.instance;

  final Rx<MasjidModel?> currentMasjid = Rx<MasjidModel?>(null);
  final RxList<AnnouncementModel> announcements = <AnnouncementModel>[].obs;
  final RxList<EventModel> events = <EventModel>[].obs;
  final RxList<DonationModel> donations = <DonationModel>[].obs;
  final Rx<BankDetailsModel?> bankDetails = Rx<BankDetailsModel?>(null);
  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadMasjidData();
  }

  /// Load all masjid data for admin
  Future<void> loadMasjidData() async {
    try {
      isLoading.value = true;
      error.value = '';

      currentMasjid.value = await _api.getMasjidById('masjid_1');
      announcements.value = await _api.getAnnouncements(masjidId: 'masjid_1');
      events.value = await _api.getEvents(masjidId: 'masjid_1');
      donations.value = await _api.getDonations(masjidId: 'masjid_1');
      bankDetails.value = await _api.getBankDetails('masjid_1');
    } catch (e) {
      error.value = 'Failed to load masjid data';
    } finally {
      isLoading.value = false;
    }
  }

  /// Update prayer timings
  Future<void> updatePrayerTimings(PrayerTimingModel timings) async {
    try {
      isLoading.value = true;
      await Future.delayed(const Duration(milliseconds: 500));
      currentMasjid.value = currentMasjid.value?.copyWith(
        prayerTimings: timings,
      );
      Get.snackbar('✅ Success', 'Prayer timings updated');
    } catch (e) {
      Get.snackbar('Error', 'Failed to update');
    } finally {
      isLoading.value = false;
    }
  }

  /// Update masjid profile
  Future<void> updateMasjidProfile(MasjidModel updatedMasjid) async {
    try {
      isLoading.value = true;
      await Future.delayed(const Duration(milliseconds: 500));
      currentMasjid.value = updatedMasjid;
      Get.snackbar('✅ Success', 'Profile updated');
    } catch (e) {
      Get.snackbar('Error', 'Failed to update');
    } finally {
      isLoading.value = false;
    }
  }

  /// Save bank / financial details
  Future<void> saveBankDetails(BankDetailsModel details) async {
    try {
      isLoading.value = true;
      await _api.saveBankDetails(details);
      bankDetails.value = details;
      Get.snackbar('✅ Success', 'Payment details saved');
    } catch (e) {
      Get.snackbar('Error', 'Failed to save payment details');
    } finally {
      isLoading.value = false;
    }
  }

  /// Create announcement
  Future<void> createAnnouncement(AnnouncementModel announcement) async {
    try {
      isLoading.value = true;
      await Future.delayed(const Duration(milliseconds: 500));
      announcements.insert(0, announcement);
      Get.snackbar('✅ Success', 'Announcement published');
    } catch (e) {
      Get.snackbar('Error', 'Failed to publish');
    } finally {
      isLoading.value = false;
    }
  }

  /// Create event
  Future<void> createEvent(EventModel event) async {
    try {
      isLoading.value = true;
      await Future.delayed(const Duration(milliseconds: 500));
      events.insert(0, event);
      Get.snackbar('✅ Success', 'Event created');
    } catch (e) {
      Get.snackbar('Error', 'Failed to create event');
    } finally {
      isLoading.value = false;
    }
  }

  /// Create donation campaign
  Future<void> createDonation(DonationModel donation) async {
    try {
      isLoading.value = true;
      await Future.delayed(const Duration(milliseconds: 500));
      donations.insert(0, donation);
      Get.snackbar('✅ Success', 'Donation campaign created');
    } catch (e) {
      Get.snackbar('Error', 'Failed to create campaign');
    } finally {
      isLoading.value = false;
    }
  }

  /// Get today's prayer times
  List<Map<String, String>> get todayPrayerTimes =>
      currentMasjid.value?.prayerTimings.toList() ?? [];

  int get followersCount => currentMasjid.value?.followersCount ?? 0;
}
