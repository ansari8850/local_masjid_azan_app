import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/services/location_service.dart';
import '../controllers/namazi_controller.dart';

/// Map-based Masjid discovery screen
/// Shows masjid markers on Google Map with name, distance, and jamaat timing
class MasjidMapScreen extends StatefulWidget {
  const MasjidMapScreen({super.key});

  @override
  State<MasjidMapScreen> createState() => _MasjidMapScreenState();
}

class _MasjidMapScreenState extends State<MasjidMapScreen> {
  final Completer<GoogleMapController> _mapController = Completer();
  final _location = LocationService.instance;
  Set<Marker> _markers = {};
  int? _selectedMarkerIndex;

  @override
  void initState() {
    super.initState();
    _buildMarkers();
  }

  void _buildMarkers() {
    final controller = Get.find<NamaziController>();
    final masjids = controller.nearbyMasjids;

    _markers = masjids.asMap().entries.map((entry) {
      final i = entry.key;
      final m = entry.value;
      return Marker(
        markerId: MarkerId(m.id),
        position: LatLng(m.latitude, m.longitude),
        infoWindow: InfoWindow(
          title: m.name,
          snippet: '${controller.getDistanceToMasjid(m).toStringAsFixed(1)} km',
          onTap: () => context.push('/namazi/masjid/${m.id}'),
        ),
        icon: BitmapDescriptor.defaultMarkerWithHue(
          controller.isSelected(m.id)
              ? BitmapDescriptor.hueGreen
              : BitmapDescriptor.hueRed,
        ),
        onTap: () {
          setState(() => _selectedMarkerIndex = i);
        },
      );
    }).toSet();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<NamaziController>();
    final masjids = controller.nearbyMasjids;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nearby Masjids'),
        actions: [
          IconButton(
            icon: const Icon(Icons.list_rounded),
            onPressed: () => context.go('/namazi/nearby'),
            tooltip: 'List View',
          ),
        ],
      ),
      body: Stack(
        children: [
          // Google Map
          GoogleMap(
            initialCameraPosition: CameraPosition(
              target: LatLng(_location.userLat.value, _location.userLng.value),
              zoom: 14,
            ),
            markers: _markers,
            myLocationEnabled: true,
            myLocationButtonEnabled: false,
            mapToolbarEnabled: false,
            zoomControlsEnabled: false,
            onMapCreated: (c) => _mapController.complete(c),
            onTap: (_) => setState(() => _selectedMarkerIndex = null),
          ),

          // Zoom controls
          Positioned(
            right: 16,
            bottom: _selectedMarkerIndex != null ? 200 : 100,
            child: Column(
              children: [
                _MapButton(
                  icon: Icons.add,
                  onTap: () async {
                    final c = await _mapController.future;
                    c.animateCamera(CameraUpdate.zoomIn());
                  },
                ),
                const SizedBox(height: 8),
                _MapButton(
                  icon: Icons.remove,
                  onTap: () async {
                    final c = await _mapController.future;
                    c.animateCamera(CameraUpdate.zoomOut());
                  },
                ),
                const SizedBox(height: 8),
                _MapButton(
                  icon: Icons.my_location,
                  onTap: () async {
                    final c = await _mapController.future;
                    c.animateCamera(
                      CameraUpdate.newLatLng(
                        LatLng(
                          _location.userLat.value,
                          _location.userLng.value,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),

          // Selected masjid bottom card
          if (_selectedMarkerIndex != null &&
              _selectedMarkerIndex! < masjids.length)
            Positioned(
              left: 16,
              right: 16,
              bottom: 24,
              child:
                  _MasjidInfoCard(
                    masjid: masjids[_selectedMarkerIndex!],
                    distance: controller.getDistanceToMasjid(
                      masjids[_selectedMarkerIndex!],
                    ),
                    isSelected: controller.isSelected(
                      masjids[_selectedMarkerIndex!].id,
                    ),
                    onTap: () => context.push(
                      '/namazi/masjid/${masjids[_selectedMarkerIndex!].id}',
                    ),
                    onSelect: () {
                      controller.selectMasjid(
                        masjids[_selectedMarkerIndex!].id,
                      );
                      setState(() => _buildMarkers());
                    },
                  ).animate().slideY(
                    begin: 0.5,
                    duration: 300.ms,
                    curve: Curves.easeOut,
                  ),
            ),
        ],
      ),
    );
  }
}

class _MapButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _MapButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      elevation: 4,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: SizedBox(
          width: 44,
          height: 44,
          child: Icon(icon, color: AppColors.primary),
        ),
      ),
    );
  }
}

class _MasjidInfoCard extends StatelessWidget {
  final dynamic masjid;
  final double distance;
  final bool isSelected;
  final VoidCallback onTap;
  final VoidCallback onSelect;

  const _MasjidInfoCard({
    required this.masjid,
    required this.distance,
    required this.isSelected,
    required this.onTap,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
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
                    size: 24,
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
                        '${distance.toStringAsFixed(1)} km away • ${masjid.sectType}',
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                if (isSelected)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.success.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'Selected',
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        color: AppColors.success,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            // Next jamaat timing
            Row(
              children: [
                Icon(
                  Icons.access_time,
                  size: 16,
                  color: AppColors.primary.withValues(alpha: 0.7),
                ),
                const SizedBox(width: 6),
                Text(
                  'Next Jamaat: ${masjid.prayerTimings.getIqamahTime("Dhuhr")}',
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: onTap,
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('View Details'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: isSelected ? null : onSelect,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(isSelected ? 'Selected' : 'Select'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
