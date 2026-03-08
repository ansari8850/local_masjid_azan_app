import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';
import '../../core/constants/app_strings.dart';
import '../models/user_model.dart';

/// Local storage service using Hive
class StorageService {
  static Box get _userBox => Hive.box(AppStrings.userBox);
  static Box get _settingsBox => Hive.box(AppStrings.settingsBox);
  static Box get _attendanceBox => Hive.box(AppStrings.attendanceBox);
  static Box get _favouritesBox => Hive.box(AppStrings.favouritesBox);

  // ─────────────────── AUTH ───────────────────

  static bool get isLoggedIn =>
      _userBox.get(AppStrings.isLoggedIn, defaultValue: false);

  static Future<void> setLoggedIn(bool value) async {
    await _userBox.put(AppStrings.isLoggedIn, value);
  }

  static String? get userRole => _userBox.get(AppStrings.userRole);

  static Future<void> setUserRole(String role) async {
    await _userBox.put(AppStrings.userRole, role);
  }

  static String? get userId => _userBox.get(AppStrings.userId);

  static Future<void> setUserId(String id) async {
    await _userBox.put(AppStrings.userId, id);
  }

  static String? get userToken => _userBox.get(AppStrings.userToken);

  static Future<void> setUserToken(String token) async {
    await _userBox.put(AppStrings.userToken, token);
  }

  /// Store user data as JSON
  static Future<void> setUser(UserModel user) async {
    await _userBox.put('user_data', jsonEncode(user.toJson()));
    await setUserId(user.id);
    await setUserRole(user.role);
    await setLoggedIn(true);
  }

  /// Retrieve user data
  static UserModel? getUser() {
    final data = _userBox.get('user_data');
    if (data != null) {
      return UserModel.fromJson(jsonDecode(data));
    }
    return null;
  }

  /// Clear auth session
  static Future<void> clearSession() async {
    await _userBox.clear();
  }

  // ─────────────────── SETTINGS ───────────────────

  static String get themeMode =>
      _settingsBox.get(AppStrings.themeMode, defaultValue: 'system');

  static Future<void> setThemeMode(String mode) async {
    await _settingsBox.put(AppStrings.themeMode, mode);
  }

  static String get languageCode =>
      _settingsBox.get(AppStrings.languageCode, defaultValue: 'en');

  static Future<void> setLanguageCode(String code) async {
    await _settingsBox.put(AppStrings.languageCode, code);
  }

  static bool get isFirstLaunch =>
      _settingsBox.get(AppStrings.isFirstLaunch, defaultValue: true);

  static Future<void> setFirstLaunch(bool value) async {
    await _settingsBox.put(AppStrings.isFirstLaunch, value);
  }

  // ─────────────────── FAVOURITES ───────────────────

  static String? get favouriteMasjidId =>
      _favouritesBox.get(AppStrings.favouriteMasjidId);

  static Future<void> setFavouriteMasjid(String masjidId) async {
    await _favouritesBox.put(AppStrings.favouriteMasjidId, masjidId);
  }

  static Future<void> clearFavouriteMasjid() async {
    await _favouritesBox.delete(AppStrings.favouriteMasjidId);
  }

  static List<String> get followedMasjids {
    final data = _favouritesBox.get('followed_masjids');
    if (data != null) {
      return List<String>.from(jsonDecode(data));
    }
    return [];
  }

  static Future<void> setFollowedMasjids(List<String> ids) async {
    await _favouritesBox.put('followed_masjids', jsonEncode(ids));
  }

  // ─────────────────── ATTENDANCE ───────────────────

  static Future<void> markAttendance(String prayerName, DateTime date) async {
    final key = '${date.toIso8601String().split('T')[0]}_$prayerName';
    await _attendanceBox.put(key, true);
  }

  static bool isAttended(String prayerName, DateTime date) {
    final key = '${date.toIso8601String().split('T')[0]}_$prayerName';
    return _attendanceBox.get(key, defaultValue: false);
  }

  static Map<String, bool> getTodayAttendance() {
    final today = DateTime.now().toIso8601String().split('T')[0];
    final prayers = ['Fajr', 'Dhuhr', 'Asr', 'Maghrib', 'Isha'];
    final map = <String, bool>{};
    for (final prayer in prayers) {
      map[prayer] = _attendanceBox.get('${today}_$prayer', defaultValue: false);
    }
    return map;
  }
}
