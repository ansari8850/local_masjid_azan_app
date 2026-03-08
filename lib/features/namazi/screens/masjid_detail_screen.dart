import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/app_utils.dart';
import '../../../data/models/models.dart';
import '../../../data/services/mock_api_service.dart';
import '../../../presentation/widgets/common_widgets.dart';
import '../controllers/namazi_controller.dart';

class MasjidDetailScreen extends StatefulWidget {
  final String masjidId;
  const MasjidDetailScreen({super.key, required this.masjidId});
  @override
  State<MasjidDetailScreen> createState() => _MasjidDetailScreenState();
}

class _MasjidDetailScreenState extends State<MasjidDetailScreen> {
  MasjidModel? _masjid;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadMasjid();
  }

  Future<void> _loadMasjid() async {
    final masjid = await MockApiService.instance.getMasjidById(widget.masjidId);
    if (mounted) {
      setState(() {
        _masjid = masjid;
        _loading = false;
      });
    }
  }

  /// Open Google Maps directions to this masjid
  Future<void> _navigateToMasjid() async {
    if (_masjid == null) return;
    final url = Uri.parse(
      'https://www.google.com/maps/dir/?api=1&destination=${_masjid!.latitude},${_masjid!.longitude}',
    );
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final namaziC = Get.find<NamaziController>();

    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (_masjid == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('Masjid not found')),
      );
    }

    final masjid = _masjid!;
    final distance = namaziC.getDistanceToMasjid(masjid);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // ─── SLIVER APP BAR ───
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: AppColors.islamicGradient,
                ),
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: CustomPaint(painter: _PatternPainter()),
                    ),
                    Center(
                      child: Icon(
                        Icons.mosque_rounded,
                        size: 80,
                        color: Colors.white.withValues(alpha: 0.3),
                      ),
                    ),
                  ],
                ),
              ),
              title: Text(masjid.name, style: const TextStyle(fontSize: 16)),
            ),
          ),

          // ─── MASJID INFO ───
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Info row
                  Row(
                    children: [
                      _InfoItem(
                        icon: Icons.location_on_outlined,
                        label: '${distance.toStringAsFixed(1)} km',
                      ),
                      const SizedBox(width: 16),
                      _InfoItem(
                        icon: Icons.group_outlined,
                        label: masjid.sectType,
                      ),
                      const SizedBox(width: 16),
                      _InfoItem(
                        icon: Icons.people_outline,
                        label: '${masjid.followersCount} followers',
                      ),
                    ],
                  ).animate().fadeIn(duration: 400.ms),

                  const SizedBox(height: 16),

                  // ─── SELECT MASJID (Single-follow rule) ───
                  Obx(() {
                    final isSelected = namaziC.isSelected(masjid.id);
                    return SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton.icon(
                        onPressed: isSelected
                            ? null
                            : () => namaziC.selectMasjid(masjid.id),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isSelected
                              ? AppColors.success
                              : AppColors.primary,
                          foregroundColor: Colors.white,
                          disabledBackgroundColor: AppColors.success.withValues(
                            alpha: 0.8,
                          ),
                          disabledForegroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        icon: Icon(
                          isSelected
                              ? Icons.check_circle
                              : Icons.mosque_rounded,
                        ),
                        label: Text(
                          isSelected
                              ? 'Your Selected Masjid'
                              : 'Select This Masjid',
                          style: GoogleFonts.poppins(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    );
                  }),

                  const SizedBox(height: 10),

                  // ─── NAVIGATE TO MASJID (Requirement #4) ───
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: OutlinedButton.icon(
                      onPressed: _navigateToMasjid,
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.primary),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      icon: const Icon(Icons.directions_rounded),
                      label: Text(
                        'Navigate to Masjid',
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),

                  if (masjid.description != null) ...[
                    const SizedBox(height: 20),
                    Text(
                      'About',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      masjid.description!,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ],
              ),
            ),
          ),

          // ─── PRAYER TIMES ───
          SliverToBoxAdapter(
            child: SectionHeader(title: "Today's Prayer Times"),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              final prayers = masjid.prayerTimings.toList();
              if (index >= prayers.length) return null;
              final prayer = prayers[index];
              return PrayerTimeCard(
                prayerName: prayer['name']!,
                azanTime: prayer['azan']!,
                iqamahTime: prayer['iqamah']!,
                isNext:
                    prayer['name']!.toLowerCase() ==
                    AppUtils.getCurrentPrayer().toLowerCase(),
              );
            }, childCount: masjid.prayerTimings.toList().length),
          ),

          // ─── CONTACT ───
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Contact',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  Card(
                    child: Column(
                      children: [
                        ListTile(
                          leading: const Icon(
                            Icons.location_on_rounded,
                            color: AppColors.primary,
                          ),
                          title: Text(masjid.address),
                          subtitle: Text(masjid.city),
                        ),
                        if (masjid.phone != null)
                          ListTile(
                            leading: const Icon(
                              Icons.phone_rounded,
                              color: AppColors.primary,
                            ),
                            title: Text(masjid.phone!),
                            trailing: IconButton(
                              icon: const Icon(
                                Icons.call,
                                color: AppColors.success,
                              ),
                              onPressed: () async {
                                final url = Uri.parse('tel:${masjid.phone}');
                                if (await canLaunchUrl(url)) {
                                  await launchUrl(url);
                                }
                              },
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 32)),
        ],
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String label;
  const _InfoItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: AppColors.primary),
        const SizedBox(width: 4),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}

class _PatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.04)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    for (double x = 0; x < size.width; x += 40) {
      for (double y = 0; y < size.height; y += 40) {
        canvas.drawCircle(Offset(x, y), 12, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
