import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/models.dart';
import '../controllers/namazi_controller.dart';
import '../../attendance/controllers/attendance_controller.dart';

/// Achievements & gamification screen
class AchievementsScreen extends StatelessWidget {
  const AchievementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final namaziC = Get.find<NamaziController>();
    final attendanceC = Get.find<AttendanceController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Achievements')),
      body: Obx(() {
        return ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // Weekly stats card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: AppColors.islamicGradient,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Text(
                    'This Week',
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '${namaziC.weeklyPrayerCount.value}',
                        style: GoogleFonts.poppins(
                          fontSize: 48,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          height: 1,
                        ),
                      ),
                      Text(
                        ' / ${namaziC.weeklyPrayerTarget.value}',
                        style: GoogleFonts.poppins(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          color: Colors.white60,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'prayers completed',
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 14),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value:
                          namaziC.weeklyPrayerCount.value /
                          namaziC.weeklyPrayerTarget.value,
                      backgroundColor: Colors.white24,
                      color: Colors.white,
                      minHeight: 10,
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(duration: 400.ms),

            const SizedBox(height: 20),

            // Streaks section
            Text(
              'Prayer Streaks',
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _StreakCard(
                  label: 'Current',
                  value: '${attendanceC.stats.value.currentStreak}',
                  icon: '🔥',
                  color: AppColors.warning,
                ),
                const SizedBox(width: 12),
                _StreakCard(
                  label: 'Longest',
                  value: '${attendanceC.stats.value.longestStreak}',
                  icon: '🏆',
                  color: AppColors.success,
                ),
                const SizedBox(width: 12),
                _StreakCard(
                  label: 'Fajr',
                  value: '${attendanceC.getPrayerStreak("Fajr")}',
                  icon: '🌅',
                  color: AppColors.info,
                ),
              ],
            ).animate().fadeIn(delay: 100.ms),

            const SizedBox(height: 24),

            // Achievements section
            Text(
              'Achievements',
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),

            ...namaziC.achievements.asMap().entries.map((entry) {
              final i = entry.key;
              final ach = entry.value;
              return _AchievementTile(
                achievement: ach,
              ).animate().fadeIn(delay: Duration(milliseconds: 150 + i * 80));
            }),
          ],
        );
      }),
    );
  }
}

class _StreakCard extends StatelessWidget {
  final String label, value, icon;
  final Color color;
  const _StreakCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withValues(alpha: 0.15)),
        ),
        child: Column(
          children: [
            Text(icon, style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 4),
            Text(
              value,
              style: GoogleFonts.poppins(
                fontSize: 22,
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              '$label days',
              style: GoogleFonts.inter(fontSize: 11, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}

class _AchievementTile extends StatelessWidget {
  final AchievementModel achievement;
  const _AchievementTile({required this.achievement});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: achievement.isUnlocked
            ? AppColors.success.withValues(alpha: 0.05)
            : Theme.of(context).brightness == Brightness.dark
            ? AppColors.cardDark
            : AppColors.cardLight,
        border: Border.all(
          color: achievement.isUnlocked
              ? AppColors.success.withValues(alpha: 0.2)
              : Theme.of(context).brightness == Brightness.dark
              ? AppColors.dividerDark
              : AppColors.dividerLight,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: achievement.isUnlocked
                  ? AppColors.success.withValues(alpha: 0.1)
                  : Colors.grey.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              achievement.icon,
              style: TextStyle(
                fontSize: 24,
                color: achievement.isUnlocked ? null : Colors.grey,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  achievement.title,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  achievement.description,
                  style: GoogleFonts.inter(fontSize: 12, color: Colors.grey),
                ),
                if (!achievement.isUnlocked) ...[
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: achievement.progressPercent,
                            backgroundColor: Colors.grey.withValues(
                              alpha: 0.15,
                            ),
                            color: AppColors.primary,
                            minHeight: 6,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${achievement.currentValue}/${achievement.targetValue}',
                        style: GoogleFonts.inter(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          if (achievement.isUnlocked)
            const Icon(Icons.check_circle, color: AppColors.success, size: 24),
        ],
      ),
    );
  }
}
