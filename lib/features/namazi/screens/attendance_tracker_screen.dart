import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../../attendance/controllers/attendance_controller.dart';

class AttendanceTrackerScreen extends StatelessWidget {
  const AttendanceTrackerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AttendanceController>();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final prayers = ['Fajr', 'Dhuhr', 'Asr', 'Maghrib', 'Isha'];

    return Scaffold(
      appBar: AppBar(title: const Text('Prayer Tracker')),
      body: Obx(
        () => RefreshIndicator(
          onRefresh: () => controller.loadAttendance(),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Stats cards
              Row(
                children: [
                  Expanded(
                    child: _StatCard(
                      title: 'This Week',
                      value: '${controller.weeklyCount}',
                      subtitle: 'prayers',
                      icon: Icons.check_circle_rounded,
                      color: AppColors.success,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _StatCard(
                      title: 'Streak',
                      value: '${controller.stats.value.currentStreak}',
                      subtitle: 'days',
                      icon: Icons.local_fire_department_rounded,
                      color: AppColors.warning,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _StatCard(
                      title: 'Total',
                      value: '${controller.stats.value.attendedPrayers}',
                      subtitle: 'prayers',
                      icon: Icons.timeline_rounded,
                      color: AppColors.info,
                    ),
                  ),
                ],
              ).animate().fadeIn(duration: 400.ms),

              const SizedBox(height: 24),
              Text(
                "Today's Prayers",
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 4),
              Text(
                'Mark each prayer as completed',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 16),

              // Prayer attendance cards
              ...prayers.asMap().entries.map((entry) {
                final prayer = entry.value;
                final attended = controller.isPrayerAttended(prayer);
                final streak = controller.getPrayerStreak(prayer);

                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    color: attended
                        ? AppColors.success.withValues(
                            alpha: isDark ? 0.15 : 0.08,
                          )
                        : (isDark ? AppColors.cardDark : AppColors.cardLight),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: attended
                          ? AppColors.success.withValues(alpha: 0.3)
                          : (isDark
                                ? AppColors.dividerDark
                                : AppColors.dividerLight),
                    ),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    leading: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: attended
                            ? AppColors.success.withValues(alpha: 0.15)
                            : AppColors.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        attended
                            ? Icons.check_circle_rounded
                            : Icons.radio_button_unchecked_rounded,
                        color: attended ? AppColors.success : AppColors.primary,
                        size: 26,
                      ),
                    ),
                    title: Text(
                      prayer,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: attended ? AppColors.success : null,
                      ),
                    ),
                    subtitle: Text(
                      attended ? '✅ Completed' : 'Tap to mark as prayed',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: attended ? AppColors.success : null,
                      ),
                    ),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.local_fire_department_rounded,
                              size: 14,
                              color: AppColors.warning,
                            ),
                            const SizedBox(width: 2),
                            Text(
                              '$streak',
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: AppColors.warning,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          'streak',
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                      ],
                    ),
                    onTap: attended
                        ? null
                        : () => controller.markPrayer(prayer),
                  ),
                ).animate().fadeIn(
                  duration: 400.ms,
                  delay: Duration(milliseconds: entry.key * 80),
                );
              }),

              const SizedBox(height: 24),

              // Weekly overview
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: AppColors.islamicGradient,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Weekly Overview',
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Day indicators
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(7, (index) {
                        final day = DateTime.now().subtract(
                          Duration(days: 6 - index),
                        );
                        final isToday = index == 6;
                        final dayNames = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
                        final completed = (index + 3) % 2 == 0; // mock pattern

                        return Column(
                          children: [
                            Text(
                              dayNames[day.weekday - 1],
                              style: GoogleFonts.inter(
                                fontSize: 12,
                                color: Colors.white60,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: completed
                                    ? Colors.white.withValues(alpha: 0.2)
                                    : Colors.transparent,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: isToday
                                      ? AppColors.secondary
                                      : Colors.white.withValues(alpha: 0.3),
                                  width: isToday ? 2 : 1,
                                ),
                              ),
                              child: completed
                                  ? const Icon(
                                      Icons.check_rounded,
                                      color: Colors.white,
                                      size: 18,
                                    )
                                  : Center(
                                      child: Text(
                                        '${day.day}',
                                        style: GoogleFonts.inter(
                                          fontSize: 12,
                                          color: Colors.white60,
                                        ),
                                      ),
                                    ),
                            ),
                          ],
                        );
                      }),
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 500.ms, duration: 500.ms),

              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardDark : AppColors.cardLight,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.dividerDark : AppColors.dividerLight,
        ),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 8),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
          Text(subtitle, style: Theme.of(context).textTheme.labelSmall),
          Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
