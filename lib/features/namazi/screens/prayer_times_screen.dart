import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/utils/app_utils.dart';
import '../../../presentation/widgets/common_widgets.dart';
import '../controllers/namazi_controller.dart';

class PrayerTimesScreen extends StatelessWidget {
  const PrayerTimesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<NamaziController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Prayer Times')),
      body: Obx(() {
        final masjid = controller.selectedMasjid.value;
        if (masjid == null)
          return const EmptyStateWidget(
            title: 'No masjid selected',
            icon: Icons.mosque_outlined,
          );

        final prayers = masjid.prayerTimings.toList();
        final currentPrayer = AppUtils.getCurrentPrayer();

        return ListView(
          padding: const EdgeInsets.symmetric(vertical: 16),
          children: [
            // Masjid info
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Text(
                masjid.name,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                AppUtils.formatDate(DateTime.now()),
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
            const SizedBox(height: 16),
            ...prayers.map(
              (p) => PrayerTimeCard(
                prayerName: p['name']!,
                azanTime: p['azan']!,
                iqamahTime: p['iqamah']!,
                isNext: p['name']!.toLowerCase() == currentPrayer.toLowerCase(),
              ),
            ),
          ],
        );
      }),
    );
  }
}
