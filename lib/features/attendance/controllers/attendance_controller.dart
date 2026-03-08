import 'package:get/get.dart';
import '../../../data/models/models.dart';
import '../../../data/services/mock_api_service.dart';
import '../../../data/services/storage_service.dart';

/// Controller for attendance tracking
class AttendanceController extends GetxController {
  final MockApiService _api = MockApiService.instance;

  final RxList<AttendanceModel> attendanceRecords = <AttendanceModel>[].obs;
  final Rx<AttendanceStats> stats = AttendanceStats().obs;
  final RxMap<String, bool> todayAttendance = <String, bool>{}.obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadAttendance();
  }

  /// Load attendance data
  Future<void> loadAttendance() async {
    try {
      isLoading.value = true;

      // Load today's attendance from local storage
      todayAttendance.value = StorageService.getTodayAttendance();

      // Load stats from mock API
      stats.value = await _api.getAttendanceStats('namazi_1');

      // Load records
      attendanceRecords.value = await _api.getAttendance('namazi_1');
    } catch (e) {
      // Silent fail
    } finally {
      isLoading.value = false;
    }
  }

  /// Mark attendance for a prayer
  Future<void> markPrayer(String prayerName) async {
    final now = DateTime.now();
    await StorageService.markAttendance(prayerName, now);
    todayAttendance[prayerName] = true;

    // Update stats
    final currentStats = stats.value;
    stats.value = AttendanceStats(
      totalPrayers: currentStats.totalPrayers,
      attendedPrayers: currentStats.attendedPrayers + 1,
      currentStreak: currentStats.currentStreak + 1,
      longestStreak: currentStats.longestStreak,
      prayerCounts: {
        ...currentStats.prayerCounts,
        prayerName: (currentStats.prayerCounts[prayerName] ?? 0) + 1,
      },
      prayerStreaks: currentStats.prayerStreaks,
    );

    Get.snackbar(
      '✅ Alhamdulillah!',
      '$prayerName prayer marked',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }

  /// Check if prayer is attended today
  bool isPrayerAttended(String prayerName) =>
      todayAttendance[prayerName] ?? false;

  /// Get weekly count
  int get weeklyCount {
    int count = 0;
    todayAttendance.forEach((key, value) {
      if (value) count++;
    });
    return count + (stats.value.attendedPrayers > 5 ? 18 : 0);
  }

  /// Get streak for a specific prayer
  int getPrayerStreak(String prayerName) =>
      stats.value.prayerStreaks[prayerName] ?? 0;
}
