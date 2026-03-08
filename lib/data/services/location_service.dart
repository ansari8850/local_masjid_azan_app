import 'dart:async';
import 'dart:math';
import 'package:get/get.dart';

/// Location service with mock support for development
/// In production, this would use geolocator package
class LocationService {
  LocationService._();
  static final LocationService instance = LocationService._();

  // Mock user location (Mumbai)
  final Rx<double> userLat = 19.0760.obs;
  final Rx<double> userLng = 72.8777.obs;
  final RxBool isLocationEnabled = false.obs;
  final RxBool isInsideGeofence = false.obs;
  Timer? _locationTimer;

  /// Initialize location service (mock)
  Future<bool> requestPermission() async {
    await Future.delayed(const Duration(milliseconds: 500));
    isLocationEnabled.value = true;
    return true;
  }

  /// Get current position (mock)
  Future<Map<String, double>> getCurrentPosition() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return {'lat': userLat.value, 'lng': userLng.value};
  }

  /// Calculate distance between two points in meters using Haversine formula
  double calculateDistance(double lat1, double lon1, double lat2, double lon2) {
    const earthRadius = 6371000.0; // meters
    final dLat = _degreesToRadians(lat2 - lat1);
    final dLon = _degreesToRadians(lon2 - lon1);
    final a =
        sin(dLat / 2) * sin(dLat / 2) +
        cos(_degreesToRadians(lat1)) *
            cos(_degreesToRadians(lat2)) *
            sin(dLon / 2) *
            sin(dLon / 2);
    final c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return earthRadius * c;
  }

  double _degreesToRadians(double degrees) => degrees * pi / 180;

  /// Check if user is within geofence radius of a masjid
  bool isWithinGeofence(
    double masjidLat,
    double masjidLng, {
    double radiusMeters = 100,
  }) {
    final distance = calculateDistance(
      userLat.value,
      userLng.value,
      masjidLat,
      masjidLng,
    );
    return distance <= radiusMeters;
  }

  /// Check if user is more than given distance from a masjid
  bool isUserFarFromMasjid(
    double masjidLat,
    double masjidLng, {
    double thresholdMeters = 1000,
  }) {
    final distance = calculateDistance(
      userLat.value,
      userLng.value,
      masjidLat,
      masjidLng,
    );
    return distance > thresholdMeters;
  }

  /// Get distance to a point in km
  double getDistanceInKm(double lat, double lng) {
    return calculateDistance(userLat.value, userLng.value, lat, lng) / 1000;
  }

  /// Start monitoring location changes (mock - simulates minor position drift)
  void startMonitoring() {
    _locationTimer?.cancel();
    _locationTimer = Timer.periodic(const Duration(seconds: 30), (_) {
      // Simulate very minor position updates
      final random = Random();
      userLat.value += (random.nextDouble() - 0.5) * 0.0001;
      userLng.value += (random.nextDouble() - 0.5) * 0.0001;
    });
  }

  /// Stop monitoring
  void stopMonitoring() {
    _locationTimer?.cancel();
  }

  /// Simulate moving user to a specific masjid (for testing geofence)
  void simulateMoveToMasjid(double lat, double lng) {
    userLat.value = lat;
    userLng.value = lng;
    isInsideGeofence.value = true;
  }

  /// Simulate moving user far away
  void simulateMoveAway() {
    userLat.value = 19.1200; // Far from all mock masjids
    userLng.value = 72.9200;
    isInsideGeofence.value = false;
  }
}
