import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/app_utils.dart';
import '../controllers/masjid_controller.dart';

/// Simplified Masjid Admin Dashboard
/// Designed for non-tech-savvy users: large buttons, minimal text, clear sections
class MasjidDashboardScreen extends StatelessWidget {
  const MasjidDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<MasjidController>();

    return Scaffold(
      body: Obx(() {
        final masjid = controller.currentMasjid.value;
        if (controller.isLoading.value && masjid == null) {
          return const Center(child: CircularProgressIndicator());
        }

        return CustomScrollView(
          slivers: [
            // ─── GREETING HEADER ───
            SliverToBoxAdapter(
              child: Container(
                padding: EdgeInsets.fromLTRB(
                  24,
                  MediaQuery.of(context).padding.top + 16,
                  24,
                  24,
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
                              const SizedBox(height: 4),
                              Text(
                                masjid?.name ?? 'Masjid Admin',
                                style: GoogleFonts.poppins(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Icon(
                            Icons.mosque_rounded,
                            color: Colors.white,
                            size: 28,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // Quick stats
                    Row(
                      children: [
                        _QuickStat(
                          label: 'Followers',
                          value: '${controller.followersCount}',
                          icon: Icons.people,
                        ),
                        const SizedBox(width: 12),
                        _QuickStat(
                          label: 'Announcements',
                          value: '${controller.announcements.length}',
                          icon: Icons.campaign,
                        ),
                        const SizedBox(width: 12),
                        _QuickStat(
                          label: 'Events',
                          value: '${controller.events.length}',
                          icon: Icons.event,
                        ),
                      ],
                    ),
                  ],
                ),
              ).animate().fadeIn(duration: 500.ms),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 24)),

            // ─── MAIN ACTIONS (5 big buttons) ───
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'Quick Actions',
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 16)),

            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1.4,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                ),
                delegate: SliverChildListDelegate([
                  _BigActionCard(
                    icon: Icons.mosque_rounded,
                    title: 'Edit Profile',
                    color: AppColors.primary,
                    onTap: () => context.push('/masjid/edit-profile'),
                  ).animate().fadeIn(delay: 100.ms),
                  _BigActionCard(
                    icon: Icons.access_time_rounded,
                    title: 'Prayer Times',
                    color: AppColors.secondary,
                    onTap: () => context.push('/masjid/manage-prayer-times'),
                  ).animate().fadeIn(delay: 200.ms),
                  _BigActionCard(
                    icon: Icons.campaign_rounded,
                    title: 'Announcement',
                    color: AppColors.info,
                    onTap: () => context.push('/masjid/create-announcement'),
                  ).animate().fadeIn(delay: 300.ms),
                  _BigActionCard(
                    icon: Icons.event_rounded,
                    title: 'Create Event',
                    color: AppColors.success,
                    onTap: () => context.push('/masjid/create-event'),
                  ).animate().fadeIn(delay: 400.ms),
                ]),
              ),
            ),

            // Full-width donation & bank details buttons
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
                child: _BigActionCard(
                  icon: Icons.volunteer_activism_rounded,
                  title: 'Donation Campaign',
                  color: AppColors.warning,
                  onTap: () => context.push('/masjid/create-donation'),
                  isWide: true,
                ).animate().fadeIn(delay: 500.ms),
              ),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
                child: _BigActionCard(
                  icon: Icons.account_balance_rounded,
                  title: 'Payment Details',
                  color: const Color(0xFF6C63FF),
                  onTap: () => context.push('/masjid/bank-details'),
                  isWide: true,
                ).animate().fadeIn(delay: 600.ms),
              ),
            ),

            // ─── PRAYER TIMES CARD ───
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  "Today's Prayer Times",
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 8)),
            SliverToBoxAdapter(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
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
                  children: controller.todayPrayerTimes.map((p) {
                    final isActive =
                        p['name']!.toLowerCase() ==
                        AppUtils.getCurrentPrayer().toLowerCase();
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 12,
                      ),
                      decoration: BoxDecoration(
                        color: isActive
                            ? AppColors.primary.withValues(alpha: 0.08)
                            : null,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            isActive ? Icons.circle : Icons.circle_outlined,
                            size: 10,
                            color: isActive ? AppColors.primary : Colors.grey,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            p['name']!,
                            style: GoogleFonts.inter(
                              fontSize: 15,
                              fontWeight: isActive
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                              color: isActive ? AppColors.primary : null,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            p['azan']!,
                            style: GoogleFonts.poppins(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: isActive ? AppColors.primary : null,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Text(
                            p['iqamah']!,
                            style: GoogleFonts.poppins(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: AppColors.secondary,
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ).animate().fadeIn(delay: 700.ms),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 100)),
          ],
        );
      }),
    );
  }
}

class _QuickStat extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _QuickStat({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Icon(icon, color: Colors.white70, size: 20),
            const SizedBox(height: 4),
            Text(
              value,
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            Text(
              label,
              style: GoogleFonts.inter(fontSize: 10, color: Colors.white60),
            ),
          ],
        ),
      ),
    );
  }
}

class _BigActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;
  final VoidCallback onTap;
  final bool isWide;

  const _BigActionCard({
    required this.icon,
    required this.title,
    required this.color,
    required this.onTap,
    this.isWide = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Material(
      color: isDark ? AppColors.cardDark : AppColors.cardLight,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.all(isWide ? 20 : 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: color.withValues(alpha: 0.2)),
          ),
          child: isWide
              ? Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(icon, color: color, size: 28),
                    ),
                    const SizedBox(width: 16),
                    Text(
                      title,
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Spacer(),
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 18,
                      color: color,
                    ),
                  ],
                )
              : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(icon, color: color, size: 28),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      title,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
