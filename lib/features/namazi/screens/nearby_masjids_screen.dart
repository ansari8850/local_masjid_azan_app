import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/masjid_model.dart';
import '../controllers/namazi_controller.dart';

/// Nearby Masjids screen with single-masjid selection rule
class NearbyMasjidsScreen extends StatelessWidget {
  const NearbyMasjidsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<NamaziController>();
    final searchQuery = ''.obs;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nearby Masjids'),
        actions: [
          IconButton(
            icon: const Icon(Icons.map_rounded),
            tooltip: 'Map View',
            onPressed: () => context.push('/namazi/map'),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: TextField(
              onChanged: (v) => searchQuery.value = v,
              decoration: InputDecoration(
                hintText: 'Search masjids...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                filled: true,
              ),
            ),
          ),

          // List with distance sorting
          Expanded(
            child: Obx(() {
              var masjids = controller.sortedNearbyMasjids;
              final q = searchQuery.value.toLowerCase();
              if (q.isNotEmpty) {
                masjids = masjids
                    .where(
                      (m) =>
                          m.name.toLowerCase().contains(q) ||
                          m.address.toLowerCase().contains(q) ||
                          m.sectType.toLowerCase().contains(q),
                    )
                    .toList();
              }

              if (masjids.isEmpty) {
                return Center(
                  child: Text(
                    'No masjids found',
                    style: GoogleFonts.inter(fontSize: 15, color: Colors.grey),
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: masjids.length,
                itemBuilder: (context, index) {
                  final m = masjids[index];
                  final isSelected = controller.isSelected(m.id);
                  final distance = controller.getDistanceToMasjid(m);

                  return _MasjidCard(
                    masjid: m,
                    distance: distance,
                    isSelected: isSelected,
                    onTap: () => context.push('/namazi/masjid/${m.id}'),
                    onSelect: () => controller.selectMasjid(m.id),
                  ).animate().fadeIn(delay: Duration(milliseconds: index * 60));
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}

class _MasjidCard extends StatelessWidget {
  final MasjidModel masjid;
  final double distance;
  final bool isSelected;
  final VoidCallback onTap;
  final VoidCallback onSelect;

  const _MasjidCard({
    required this.masjid,
    required this.distance,
    required this.isSelected,
    required this.onTap,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: isSelected
            ? const BorderSide(color: AppColors.primary, width: 2)
            : BorderSide.none,
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              // Mosque icon
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  gradient: isSelected ? AppColors.islamicGradient : null,
                  color: isSelected
                      ? null
                      : AppColors.primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  Icons.mosque_rounded,
                  color: isSelected ? Colors.white : AppColors.primary,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),

              // Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      masjid.name,
                      style: GoogleFonts.poppins(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${distance.toStringAsFixed(1)} km • ${masjid.sectType}',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                    Text(
                      masjid.address,
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        color: Colors.grey,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),

              // Select button
              if (isSelected)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.success.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.check_circle,
                        color: AppColors.success,
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Selected',
                        style: GoogleFonts.inter(
                          fontSize: 11,
                          color: AppColors.success,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                )
              else
                OutlinedButton(
                  onPressed: onSelect,
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.primary),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 6,
                    ),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    'Select',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
