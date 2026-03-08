import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/models.dart';
import '../controllers/masjid_controller.dart';

class ManagePrayerTimesScreen extends StatefulWidget {
  const ManagePrayerTimesScreen({super.key});
  @override
  State<ManagePrayerTimesScreen> createState() =>
      _ManagePrayerTimesScreenState();
}

class _ManagePrayerTimesScreenState extends State<ManagePrayerTimesScreen> {
  final Map<String, Map<String, TextEditingController>> _controllers = {};
  final _prayers = ['Fajr', 'Dhuhr', 'Asr', 'Maghrib', 'Isha'];

  @override
  void initState() {
    super.initState();
    final timings =
        Get.find<MasjidController>().currentMasjid.value?.prayerTimings;
    for (final p in _prayers) {
      _controllers[p] = {
        'azan': TextEditingController(text: timings?.getAzanTime(p) ?? ''),
        'iqamah': TextEditingController(text: timings?.getIqamahTime(p) ?? ''),
      };
    }
  }

  @override
  void dispose() {
    for (final entry in _controllers.values) {
      for (final c in entry.values) {
        c.dispose();
      }
    }
    super.dispose();
  }

  Future<void> _pickTime(TextEditingController controller) async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: Theme.of(
            context,
          ).colorScheme.copyWith(primary: AppColors.primary),
        ),
        child: child!,
      ),
    );
    if (time != null) {
      controller.text =
          '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<MasjidController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Manage Prayer Times')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Info card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.primarySurface,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline_rounded, color: AppColors.primary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Tap on any time field to update. Changes will be visible to all followers.',
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(color: AppColors.primary),
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(duration: 400.ms),
            const SizedBox(height: 24),

            // Prayer time fields
            ...List.generate(_prayers.length, (index) {
              final prayer = _prayers[index];
              return _PrayerTimeEditor(
                prayerName: prayer,
                azanController: _controllers[prayer]!['azan']!,
                iqamahController: _controllers[prayer]!['iqamah']!,
                onAzanTap: () => _pickTime(_controllers[prayer]!['azan']!),
                onIqamahTap: () => _pickTime(_controllers[prayer]!['iqamah']!),
              ).animate().fadeIn(
                duration: 400.ms,
                delay: Duration(milliseconds: index * 80),
              );
            }),

            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: () {
                  final timings = PrayerTimingModel(
                    fajrAzan: _controllers['Fajr']!['azan']!.text,
                    fajrIqamah: _controllers['Fajr']!['iqamah']!.text,
                    dhuhrAzan: _controllers['Dhuhr']!['azan']!.text,
                    dhuhrIqamah: _controllers['Dhuhr']!['iqamah']!.text,
                    asrAzan: _controllers['Asr']!['azan']!.text,
                    asrIqamah: _controllers['Asr']!['iqamah']!.text,
                    maghribAzan: _controllers['Maghrib']!['azan']!.text,
                    maghribIqamah: _controllers['Maghrib']!['iqamah']!.text,
                    ishaAzan: _controllers['Isha']!['azan']!.text,
                    ishaIqamah: _controllers['Isha']!['iqamah']!.text,
                  );
                  controller.updatePrayerTimings(timings);
                  context.pop();
                },
                child: const Text('Save Prayer Times'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PrayerTimeEditor extends StatelessWidget {
  final String prayerName;
  final TextEditingController azanController;
  final TextEditingController iqamahController;
  final VoidCallback onAzanTap;
  final VoidCallback onIqamahTap;

  const _PrayerTimeEditor({
    required this.prayerName,
    required this.azanController,
    required this.iqamahController,
    required this.onAzanTap,
    required this.onIqamahTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardDark : AppColors.cardLight,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.dividerDark : AppColors.dividerLight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            prayerName,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: onAzanTap,
                  child: AbsorbPointer(
                    child: TextFormField(
                      controller: azanController,
                      decoration: const InputDecoration(
                        labelText: 'Azan Time',
                        prefixIcon: Icon(
                          Icons.volume_up_rounded,
                          color: AppColors.primary,
                          size: 20,
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                      ),
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: GestureDetector(
                  onTap: onIqamahTap,
                  child: AbsorbPointer(
                    child: TextFormField(
                      controller: iqamahController,
                      decoration: const InputDecoration(
                        labelText: 'Iqamah Time',
                        prefixIcon: Icon(
                          Icons.timer_rounded,
                          color: AppColors.secondary,
                          size: 20,
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                      ),
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
