import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/services/storage_service.dart';

/// Language controller with proper Flutter l10n integration
class LanguageController extends GetxController {
  final Rx<Locale> currentLocale = const Locale('en').obs;

  static const Map<String, String> supportedLanguages = {
    'en': 'English',
    'hi': 'हिंदी',
    'ur': 'اردو',
    'ar': 'العربية',
  };

  static const List<Locale> supportedLocales = [
    Locale('en'),
    Locale('hi'),
    Locale('ur'),
    Locale('ar'),
  ];

  @override
  void onInit() {
    super.onInit();
    _loadLanguage();
  }

  void _loadLanguage() {
    final code = StorageService.languageCode;
    currentLocale.value = Locale(code);
  }

  /// Change the app language - instantly updates the entire app
  Future<void> changeLanguage(String code) async {
    currentLocale.value = Locale(code);
    await StorageService.setLanguageCode(code);
    // Force MaterialApp rebuild via GetX locale update
    Get.updateLocale(Locale(code));
  }

  String get currentLanguageName =>
      supportedLanguages[currentLocale.value.languageCode] ?? 'English';

  bool get isRtl =>
      currentLocale.value.languageCode == 'ar' ||
      currentLocale.value.languageCode == 'ur';
}
