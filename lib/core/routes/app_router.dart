import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:get/get.dart';
import '../../features/auth/controllers/auth_controller.dart';
// Auth screens
import '../../features/auth/screens/splash_screen.dart';
import '../../features/auth/screens/role_selection_screen.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/signup_screen.dart';
import '../../features/auth/screens/otp_screen.dart';
import '../../features/auth/screens/forgot_password_screen.dart';
// Masjid admin screens
import '../../features/masjid/screens/masjid_shell.dart';
import '../../features/masjid/screens/masjid_dashboard_screen.dart';
import '../../features/masjid/screens/edit_masjid_profile_screen.dart';
import '../../features/masjid/screens/manage_prayer_times_screen.dart';
import '../../features/masjid/screens/upload_azan_screen.dart';
import '../../features/masjid/screens/create_announcement_screen.dart';
import '../../features/masjid/screens/create_event_screen.dart';
import '../../features/masjid/screens/create_donation_screen.dart';
import '../../features/masjid/screens/followers_list_screen.dart';
import '../../features/masjid/screens/bank_details_screen.dart';
// Namazi screens
import '../../features/namazi/screens/namazi_shell.dart';
import '../../features/namazi/screens/namazi_home_screen.dart';
import '../../features/namazi/screens/nearby_masjids_screen.dart';
import '../../features/namazi/screens/masjid_detail_screen.dart';
import '../../features/namazi/screens/prayer_times_screen.dart';
import '../../features/namazi/screens/azan_player_screen.dart';
import '../../features/namazi/screens/attendance_tracker_screen.dart';
import '../../features/namazi/screens/masjid_feed_screen.dart';
import '../../features/namazi/screens/events_screen.dart';
import '../../features/namazi/screens/donations_screen.dart';
import '../../features/namazi/screens/donate_screen.dart';
import '../../features/namazi/screens/user_profile_screen.dart';
import '../../features/namazi/screens/settings_screen.dart';
import '../../features/namazi/screens/masjid_map_screen.dart';
import '../../features/namazi/screens/notifications_screen.dart';
import '../../features/namazi/screens/achievements_screen.dart';

/// App router configuration with all routes
class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    debugLogDiagnostics: true,
    redirect: _guard,
    routes: [
      // ═══════════════ AUTH ROUTES ═══════════════
      GoRoute(
        path: '/',
        name: 'splash',
        builder: (_, __) => const SplashScreen(),
      ),
      GoRoute(
        path: '/role-selection',
        name: 'roleSelection',
        builder: (_, __) => const RoleSelectionScreen(),
      ),
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (_, __) => const LoginScreen(),
      ),
      GoRoute(
        path: '/signup',
        name: 'signup',
        builder: (_, __) => const SignupScreen(),
      ),
      GoRoute(
        path: '/otp',
        name: 'otp',
        builder: (_, state) =>
            OtpScreen(email: state.uri.queryParameters['email'] ?? ''),
      ),
      GoRoute(
        path: '/forgot-password',
        name: 'forgotPassword',
        builder: (_, __) => const ForgotPasswordScreen(),
      ),

      // ═══════════════ MASJID ADMIN ROUTES ═══════════════
      ShellRoute(
        builder: (_, __, child) => MasjidShell(child: child),
        routes: [
          GoRoute(
            path: '/masjid/dashboard',
            name: 'masjidDashboard',
            builder: (_, __) => const MasjidDashboardScreen(),
          ),
          GoRoute(
            path: '/masjid/announcements',
            name: 'masjidAnnouncements',
            builder: (_, __) => const CreateAnnouncementScreen(),
          ),
          GoRoute(
            path: '/masjid/events',
            name: 'masjidEvents',
            builder: (_, __) => const CreateEventScreen(),
          ),
          GoRoute(
            path: '/masjid/profile',
            name: 'masjidProfile',
            builder: (_, __) => const EditMasjidProfileScreen(),
          ),
        ],
      ),
      // Non-shell masjid routes
      GoRoute(
        path: '/masjid/edit-profile',
        name: 'editMasjidProfile',
        builder: (_, __) => const EditMasjidProfileScreen(),
      ),
      GoRoute(
        path: '/masjid/manage-prayer-times',
        name: 'managePrayerTimes',
        builder: (_, __) => const ManagePrayerTimesScreen(),
      ),
      GoRoute(
        path: '/masjid/upload-azan',
        name: 'uploadAzan',
        builder: (_, __) => const UploadAzanScreen(),
      ),
      GoRoute(
        path: '/masjid/create-announcement',
        name: 'createAnnouncement',
        builder: (_, __) => const CreateAnnouncementScreen(),
      ),
      GoRoute(
        path: '/masjid/create-event',
        name: 'createEvent',
        builder: (_, __) => const CreateEventScreen(),
      ),
      GoRoute(
        path: '/masjid/create-donation',
        name: 'createDonation',
        builder: (_, __) => const CreateDonationScreen(),
      ),
      GoRoute(
        path: '/masjid/followers',
        name: 'followersList',
        builder: (_, __) => const FollowersListScreen(),
      ),
      GoRoute(
        path: '/masjid/bank-details',
        name: 'bankDetails',
        builder: (_, __) => const BankDetailsScreen(),
      ),

      // ═══════════════ NAMAZI USER ROUTES ═══════════════
      ShellRoute(
        builder: (_, __, child) => NamaziShell(child: child),
        routes: [
          GoRoute(
            path: '/namazi/home',
            name: 'namaziHome',
            builder: (_, __) => const NamaziHomeScreen(),
          ),
          GoRoute(
            path: '/namazi/nearby',
            name: 'nearbyMasjids',
            builder: (_, __) => const NearbyMasjidsScreen(),
          ),
          GoRoute(
            path: '/namazi/attendance',
            name: 'attendance',
            builder: (_, __) => const AttendanceTrackerScreen(),
          ),
          GoRoute(
            path: '/namazi/feed',
            name: 'feed',
            builder: (_, __) => const MasjidFeedScreen(),
          ),
          GoRoute(
            path: '/namazi/profile',
            name: 'userProfile',
            builder: (_, __) => const UserProfileScreen(),
          ),
        ],
      ),
      // Non-shell namazi routes
      GoRoute(
        path: '/namazi/masjid/:id',
        name: 'masjidDetail',
        builder: (_, state) =>
            MasjidDetailScreen(masjidId: state.pathParameters['id'] ?? ''),
      ),
      GoRoute(
        path: '/namazi/prayer-times',
        name: 'prayerTimes',
        builder: (_, __) => const PrayerTimesScreen(),
      ),
      GoRoute(
        path: '/namazi/azan-player',
        name: 'azanPlayer',
        builder: (_, __) => const AzanPlayerScreen(),
      ),
      GoRoute(
        path: '/namazi/events',
        name: 'events',
        builder: (_, __) => const EventsScreen(),
      ),
      GoRoute(
        path: '/namazi/donations',
        name: 'donations',
        builder: (_, __) => const DonationsScreen(),
      ),
      GoRoute(
        path: '/namazi/donate/:id',
        name: 'donate',
        builder: (_, state) =>
            DonateScreen(donationId: state.pathParameters['id'] ?? ''),
      ),
      GoRoute(
        path: '/namazi/settings',
        name: 'settings',
        builder: (_, __) => const SettingsScreen(),
      ),
      GoRoute(
        path: '/namazi/map',
        name: 'masjidMap',
        builder: (_, __) => const MasjidMapScreen(),
      ),
      GoRoute(
        path: '/namazi/notifications',
        name: 'notifications',
        builder: (_, __) => const NotificationsScreen(),
      ),
      GoRoute(
        path: '/namazi/achievements',
        name: 'achievements',
        builder: (_, __) => const AchievementsScreen(),
      ),
    ],
  );

  /// Auth guard
  static String? _guard(BuildContext context, GoRouterState state) {
    final authController = Get.find<AuthController>();
    final isLoggedIn = authController.isLoggedIn.value;
    final isAuthRoute = [
      '/',
      '/role-selection',
      '/login',
      '/signup',
      '/otp',
      '/forgot-password',
    ].contains(state.matchedLocation);

    if (isLoggedIn && isAuthRoute) {
      return authController.isMasjidAdmin
          ? '/masjid/dashboard'
          : '/namazi/home';
    }
    return null;
  }
}
