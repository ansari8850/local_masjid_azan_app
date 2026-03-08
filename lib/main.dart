import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'core/constants/app_strings.dart';
import 'core/localization/language_controller.dart';
import 'core/routes/app_router.dart';
import 'core/themes/app_theme.dart';
import 'data/services/location_service.dart';
import 'features/attendance/controllers/attendance_controller.dart';
import 'features/auth/controllers/auth_controller.dart';
import 'features/auth/controllers/theme_controller.dart';
import 'features/azan/controllers/azan_controller.dart';
import 'features/masjid/controllers/masjid_controller.dart';
import 'features/namazi/controllers/namazi_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Initialize Hive
  await Hive.initFlutter();
  await Hive.openBox(AppStrings.userBox);
  await Hive.openBox(AppStrings.settingsBox);
  await Hive.openBox(AppStrings.attendanceBox);
  await Hive.openBox(AppStrings.favouritesBox);

  // Initialize location service
  await LocationService.instance.requestPermission();

  // Initialize GetX controllers (put eager, lazyPut deferred)
  Get.put(ThemeController());
  Get.put(LanguageController());
  Get.put(AuthController());
  Get.lazyPut(() => MasjidController(), fenix: true);
  Get.lazyPut(() => NamaziController(), fenix: true);
  Get.lazyPut(() => AttendanceController(), fenix: true);
  Get.lazyPut(() => AzanController(), fenix: true);

  runApp(const MasjidConnectApp());
}

class MasjidConnectApp extends StatelessWidget {
  const MasjidConnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeC = Get.find<ThemeController>();
    final langC = Get.find<LanguageController>();

    return Obx(
      () => MaterialApp.router(
        title: 'Masjid Connect',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: themeC.themeMode.value,
        routerConfig: AppRouter.router,

        // ─── LOCALIZATION (Requirement #6) ───
        locale: langC.currentLocale.value,
        supportedLocales: LanguageController.supportedLocales,
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
      ),
    );
  }
}
