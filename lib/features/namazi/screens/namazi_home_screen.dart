import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/app_utils.dart';
import '../../attendance/controllers/attendance_controller.dart';
import '../controllers/namazi_controller.dart';

/// Improved Namazi Home Dashboard (Requirement #9)
/// Shows: next prayer countdown, favourite masjid, jamaat time, quick nav,
///        prayer countdown card, masjid info card, weekly stats, announcements
class NamaziHomeScreen extends StatefulWidget {
  const NamaziHomeScreen({super.key});

  @override
  State<NamaziHomeScreen> createState() => _NamaziHomeScreenState();
}

class _NamaziHomeScreenState extends State<NamaziHomeScreen> {
  Timer? _countdownTimer;
  final RxString _countdownText = ''.obs;
  final RxString _nextPrayer = ''.obs;

  @override
  void initState() {
    super.initState();
    _updateCountdown();
    _countdownTimer = Timer.periodic(
      const Duration(seconds: 1),
      (_) => _updateCountdown(),
    );
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    super.dispose();
  }

  void _updateCountdown() {
    final currentPrayer = AppUtils.getCurrentPrayer();
    _nextPrayer.value = currentPrayer;

    // Get next prayer time from selected masjid
    final controller = Get.find<NamaziController>();
    final masjid = controller.selectedMasjid.value;
    if (masjid != null) {
      final azanTime = masjid.prayerTimings.getAzanTime(currentPrayer);
      final mins = AppUtils.minutesUntil(azanTime);
      if (mins > 0) {
        final h = mins ~/ 60;
        final m = mins % 60;
        _countdownText.value = h > 0 ? '${h}h ${m}m' : '${m}m';
      } else {
        _countdownText.value = 'Now';
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<NamaziController>();
    final attendanceC = Get.find<AttendanceController>();

    return Scaffold(
      body: Obx(() {
        if (controller.isLoading.value && controller.nearbyMasjids.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        // Show distance warning / masjid selection prompt
        if (controller.selectedMasjid.value == null) {
          return _buildNoMasjidSelected(context);
        }

        final masjid = controller.selectedMasjid.value!;

        return RefreshIndicator(
          onRefresh: controller.loadData,
          child: CustomScrollView(
            slivers: [
              // ─── GREETING + NOTIFICATION HEADER ───
              SliverToBoxAdapter(
                child: Container(
                  padding: EdgeInsets.fromLTRB(
                    20,
                    MediaQuery.of(context).padding.top + 12,
                    20,
                    20,
                  ),
                  decoration: const BoxDecoration(
                    gradient: AppColors.islamicGradient,
                    borderRadius: BorderRadius.vertical(
                      bottom: Radius.circular(28),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  AppUtils.getGreeting(),
                                  style: GoogleFonts.inter(
                                    fontSize: 14,
                                    color: Colors.white70,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Ahmed Khan',
                                  style: GoogleFonts.poppins(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // Notification badge
                          Stack(
                            children: [
                              IconButton(
                                icon: const Icon(
                                  Icons.notifications_outlined,
                                  color: Colors.white,
                                  size: 28,
                                ),
                                onPressed: () =>
                                    context.push('/namazi/notifications'),
                              ),
                              if (controller.unreadNotificationCount > 0)
                                Positioned(
                                  right: 6,
                                  top: 6,
                                  child: Container(
                                    width: 18,
                                    height: 18,
                                    decoration: const BoxDecoration(
                                      color: Colors.red,
                                      shape: BoxShape.circle,
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                      '${controller.unreadNotificationCount}',
                                      style: const TextStyle(
                                        fontSize: 10,
                                        color: Colors.white,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // ─── PRAYER COUNTDOWN CARD ───
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: const Icon(
                                Icons.access_time_rounded,
                                color: Colors.white,
                                size: 28,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Obx(
                                    () => Text(
                                      'Next: ${_nextPrayer.value}',
                                      style: GoogleFonts.inter(
                                        fontSize: 13,
                                        color: Colors.white70,
                                      ),
                                    ),
                                  ),
                                  Obx(
                                    () => Text(
                                      _countdownText.value,
                                      style: GoogleFonts.poppins(
                                        fontSize: 28,
                                        fontWeight: FontWeight.w800,
                                        color: Colors.white,
                                        height: 1.2,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  'Jamaat',
                                  style: GoogleFonts.inter(
                                    fontSize: 11,
                                    color: Colors.white60,
                                  ),
                                ),
                                Text(
                                  masjid.prayerTimings.getIqamahTime(
                                    _nextPrayer.value,
                                  ),
                                  style: GoogleFonts.poppins(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ).animate().fadeIn(duration: 400.ms),
              ),

              const SliverToBoxAdapter(child: SizedBox(height: 20)),

              // ─── QUICK ACTIONS ───
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 90,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: [
                      _QuickAction(
                        icon: Icons.map_rounded,
                        label: 'Map',
                        color: AppColors.primary,
                        onTap: () => context.push('/namazi/map'),
                      ),
                      _QuickAction(
                        icon: Icons.access_time_filled,
                        label: 'Prayer Times',
                        color: AppColors.secondary,
                        onTap: () => context.push('/namazi/prayer-times'),
                      ),
                      _QuickAction(
                        icon: Icons.emoji_events_rounded,
                        label: 'Achievements',
                        color: AppColors.warning,
                        onTap: () => context.push('/namazi/achievements'),
                      ),
                      _QuickAction(
                        icon: Icons.volunteer_activism,
                        label: 'Donate',
                        color: AppColors.success,
                        onTap: () => context.push('/namazi/donations'),
                      ),
                      _QuickAction(
                        icon: Icons.volume_up_rounded,
                        label: 'Azan',
                        color: AppColors.info,
                        onTap: () => context.push('/namazi/azan-player'),
                      ),
                    ],
                  ),
                ).animate().fadeIn(delay: 200.ms),
              ),

              const SliverToBoxAdapter(child: SizedBox(height: 16)),

              // ─── MASJID INFO CARD ───
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: _buildMasjidInfoCard(context, masjid, controller),
                ).animate().fadeIn(delay: 300.ms),
              ),

              const SliverToBoxAdapter(child: SizedBox(height: 16)),

              // ─── WEEKLY PRAYER STATS ───
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: _buildWeeklyStatsCard(
                    context,
                    controller,
                    attendanceC,
                  ),
                ).animate().fadeIn(delay: 400.ms),
              ),

              const SliverToBoxAdapter(child: SizedBox(height: 16)),

              // ─── GEOFENCE ATTENDANCE BUTTON ───
              if (controller.isInsideGeofence.value)
                SliverToBoxAdapter(
                  child:
                      Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: AppColors.success.withValues(
                                  alpha: 0.08,
                                ),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: AppColors.success.withValues(
                                    alpha: 0.2,
                                  ),
                                ),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.location_on,
                                    color: AppColors.success,
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      'You are near ${masjid.name}',
                                      style: GoogleFonts.inter(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                  ElevatedButton(
                                    onPressed: () =>
                                        context.go('/namazi/attendance'),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.success,
                                      foregroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                    child: const Text('Mark Prayer'),
                                  ),
                                ],
                              ),
                            ),
                          )
                          .animate()
                          .fadeIn(delay: 450.ms)
                          .shimmer(duration: const Duration(seconds: 2)),
                ),

              const SliverToBoxAdapter(child: SizedBox(height: 16)),

              // ─── ANNOUNCEMENTS ───
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Announcements',
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      TextButton(
                        onPressed: () => context.go('/namazi/feed'),
                        child: const Text('See All'),
                      ),
                    ],
                  ),
                ),
              ),

              SliverList(
                delegate: SliverChildBuilderDelegate((context, index) {
                  if (index >= controller.feed.length || index >= 3)
                    return null;
                  final ann = controller.feed[index];
                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 2,
                    ),
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Icons.campaign_rounded,
                        color: AppColors.primary,
                        size: 20,
                      ),
                    ),
                    title: Text(
                      ann.title,
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    subtitle: Text(
                      ann.masjidName,
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                    trailing: Text(
                      AppUtils.formatRelativeDate(ann.createdAt),
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        color: Colors.grey,
                      ),
                    ),
                  );
                }, childCount: controller.feed.length.clamp(0, 3)),
              ),

              const SliverToBoxAdapter(child: SizedBox(height: 100)),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildNoMasjidSelected(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.mosque_outlined,
              size: 80,
              color: AppColors.primary.withValues(alpha: 0.3),
            ),
            const SizedBox(height: 20),
            Text(
              'No Masjid Selected',
              style: GoogleFonts.poppins(
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Please select a nearby masjid to get started with prayer times, attendance, and more.',
              style: GoogleFonts.inter(fontSize: 14, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 28),
            ElevatedButton.icon(
              onPressed: () => context.go('/namazi/nearby'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 28,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              icon: const Icon(Icons.search),
              label: Text(
                'Find Nearby Masjids',
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () => context.push('/namazi/map'),
              icon: const Icon(Icons.map_rounded),
              label: const Text('Open Map'),
              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 28,
                  vertical: 14,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMasjidInfoCard(
    BuildContext context,
    dynamic masjid,
    NamaziController controller,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark
            ? AppColors.cardDark
            : AppColors.cardLight,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Theme.of(context).brightness == Brightness.dark
              ? AppColors.dividerDark
              : AppColors.dividerLight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: AppColors.islamicGradient,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.mosque_rounded,
                  color: Colors.white,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      masjid.name,
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      '${controller.getDistanceToMasjid(masjid).toStringAsFixed(1)} km • ${masjid.sectType}',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.open_in_new_rounded, size: 20),
                onPressed: () => context.push('/namazi/masjid/${masjid.id}'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(height: 1),
          const SizedBox(height: 8),
          // Next 3 prayer times
          ...controller.selectedPrayerTimes.take(5).map((p) {
            final isActive =
                p['name']!.toLowerCase() ==
                AppUtils.getCurrentPrayer().toLowerCase();
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 3),
              child: Row(
                children: [
                  if (isActive)
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                    )
                  else
                    const SizedBox(width: 6),
                  const SizedBox(width: 8),
                  Text(
                    p['name']!,
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: isActive ? FontWeight.w700 : FontWeight.w400,
                      color: isActive ? AppColors.primary : null,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    p['azan']!,
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Text(
                    p['iqamah']!,
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      color: AppColors.secondary,
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildWeeklyStatsCard(
    BuildContext context,
    NamaziController controller,
    AttendanceController attendanceC,
  ) {
    final progress =
        controller.weeklyPrayerCount.value /
        controller.weeklyPrayerTarget.value;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark
            ? AppColors.cardDark
            : AppColors.cardLight,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Theme.of(context).brightness == Brightness.dark
              ? AppColors.dividerDark
              : AppColors.dividerLight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('📊', style: const TextStyle(fontSize: 20)),
              const SizedBox(width: 8),
              Text(
                'Weekly Progress',
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              TextButton(
                onPressed: () => context.push('/namazi/achievements'),
                child: Text('Details', style: GoogleFonts.inter(fontSize: 12)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '${controller.weeklyPrayerCount.value}/${controller.weeklyPrayerTarget.value} prayers this week',
            style: GoogleFonts.inter(fontSize: 13, color: Colors.grey),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: AppColors.primary.withValues(alpha: 0.1),
              color: AppColors.primary,
              minHeight: 8,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              _MiniStat(
                '🔥',
                'Streak',
                '${attendanceC.stats.value.currentStreak}',
              ),
              _MiniStat(
                '🌅',
                'Fajr',
                '${attendanceC.getPrayerStreak("Fajr")}d',
              ),
              _MiniStat(
                '📿',
                'Total',
                '${attendanceC.stats.value.attendedPrayers}',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _QuickAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Column(
        children: [
          Material(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(16),
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: onTap,
              child: SizedBox(
                width: 56,
                height: 56,
                child: Icon(icon, color: color, size: 26),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  final String emoji, label, value;
  const _MiniStat(this.emoji, this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 16)),
          const SizedBox(width: 4),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                label,
                style: GoogleFonts.inter(fontSize: 10, color: Colors.grey),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
