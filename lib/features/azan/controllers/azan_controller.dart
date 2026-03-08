import 'package:get/get.dart';
import '../../../data/models/models.dart';
import '../../../data/services/mock_api_service.dart';

/// Controller for azan audio playback
class AzanController extends GetxController {
  final MockApiService _api = MockApiService.instance;

  final RxList<AzanAudioModel> azanLibrary = <AzanAudioModel>[].obs;
  final Rx<AzanAudioModel?> selectedAzan = Rx<AzanAudioModel?>(null);
  final RxBool isPlaying = false.obs;
  final RxBool isLoading = false.obs;
  final Rx<Duration> currentPosition = Duration.zero.obs;
  final Rx<Duration> totalDuration = Duration.zero.obs;

  @override
  void onInit() {
    super.onInit();
    loadAzanLibrary();
  }

  /// Load azan audio library
  Future<void> loadAzanLibrary() async {
    try {
      isLoading.value = true;
      azanLibrary.value = await _api.getAzanAudios();
      if (azanLibrary.isNotEmpty) {
        selectedAzan.value = azanLibrary.first;
      }
    } catch (e) {
      // Silent fail
    } finally {
      isLoading.value = false;
    }
  }

  /// Select azan audio
  void selectAzan(AzanAudioModel azan) {
    selectedAzan.value = azan;
    isPlaying.value = false;
    currentPosition.value = Duration.zero;
    totalDuration.value = azan.duration ?? const Duration(minutes: 4);
  }

  /// Toggle play/pause
  void togglePlayPause() {
    isPlaying.value = !isPlaying.value;
    if (isPlaying.value) {
      _simulatePlayback();
    }
  }

  /// Play azan
  void playAzan() {
    isPlaying.value = true;
    _simulatePlayback();
  }

  /// Stop azan
  void stopAzan() {
    isPlaying.value = false;
    currentPosition.value = Duration.zero;
  }

  /// Simulate playback progress
  void _simulatePlayback() async {
    totalDuration.value =
        selectedAzan.value?.duration ?? const Duration(minutes: 4);
    while (isPlaying.value && currentPosition.value < totalDuration.value) {
      await Future.delayed(const Duration(seconds: 1));
      if (isPlaying.value) {
        currentPosition.value += const Duration(seconds: 1);
      }
    }
    if (currentPosition.value >= totalDuration.value) {
      isPlaying.value = false;
      currentPosition.value = Duration.zero;
    }
  }

  /// Get progress
  double get progress {
    if (totalDuration.value.inSeconds == 0) return 0;
    return currentPosition.value.inSeconds / totalDuration.value.inSeconds;
  }

  /// Format duration
  String formatDuration(Duration d) {
    String minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    String seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}
