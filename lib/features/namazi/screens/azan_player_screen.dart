import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../../azan/controllers/azan_controller.dart';

class AzanPlayerScreen extends StatelessWidget {
  const AzanPlayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AzanController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Azan Player')),
      body: Obx(() {
        final selectedAzan = controller.selectedAzan.value;
        if (selectedAzan == null)
          return const Center(child: CircularProgressIndicator());

        return Column(
          children: [
            const Spacer(),
            // Album art
            Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    gradient: AppColors.islamicGradient,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.3),
                        blurRadius: 30,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Spinning pattern when playing
                      if (controller.isPlaying.value)
                        const Icon(
                              Icons.mosque_rounded,
                              size: 80,
                              color: Colors.white,
                            )
                            .animate(onPlay: (c) => c.repeat())
                            .rotate(duration: const Duration(seconds: 8)),
                      if (!controller.isPlaying.value)
                        const Icon(
                          Icons.mosque_rounded,
                          size: 80,
                          color: Colors.white,
                        ),
                    ],
                  ),
                )
                .animate()
                .fadeIn(duration: 600.ms)
                .scale(begin: const Offset(0.8, 0.8)),

            const SizedBox(height: 32),

            // Azan name
            Text(
              selectedAzan.name,
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight: FontWeight.w700,
              ),
            ).animate().fadeIn(delay: 200.ms),
            const SizedBox(height: 4),
            Text(
              selectedAzan.reciter,
              style: Theme.of(context).textTheme.bodyMedium,
            ).animate().fadeIn(delay: 300.ms),

            const SizedBox(height: 32),

            // Progress bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                children: [
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      trackHeight: 4,
                      thumbShape: const RoundSliderThumbShape(
                        enabledThumbRadius: 6,
                      ),
                      activeTrackColor: AppColors.primary,
                      inactiveTrackColor: AppColors.primary.withValues(
                        alpha: 0.2,
                      ),
                      thumbColor: AppColors.primary,
                    ),
                    child: Slider(
                      value: controller.progress.clamp(0.0, 1.0),
                      onChanged: (_) {},
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        controller.formatDuration(
                          controller.currentPosition.value,
                        ),
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                      Text(
                        controller.formatDuration(
                          controller.totalDuration.value,
                        ),
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                    ],
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 400.ms),

            const SizedBox(height: 24),

            // Controls
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Previous
                IconButton(
                  icon: const Icon(Icons.skip_previous_rounded, size: 36),
                  onPressed: () {
                    final idx = controller.azanLibrary.indexWhere(
                      (a) => a.id == selectedAzan.id,
                    );
                    if (idx > 0)
                      controller.selectAzan(controller.azanLibrary[idx - 1]);
                  },
                ),
                const SizedBox(width: 24),
                // Play/Pause
                GestureDetector(
                  onTap: controller.togglePlayPause,
                  child: Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      gradient: AppColors.islamicGradient,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.3),
                          blurRadius: 16,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Icon(
                      controller.isPlaying.value
                          ? Icons.pause_rounded
                          : Icons.play_arrow_rounded,
                      color: Colors.white,
                      size: 36,
                    ),
                  ),
                ).animate().scale(begin: const Offset(0.8, 0.8), delay: 500.ms),
                const SizedBox(width: 24),
                // Next
                IconButton(
                  icon: const Icon(Icons.skip_next_rounded, size: 36),
                  onPressed: () {
                    final idx = controller.azanLibrary.indexWhere(
                      (a) => a.id == selectedAzan.id,
                    );
                    if (idx < controller.azanLibrary.length - 1)
                      controller.selectAzan(controller.azanLibrary[idx + 1]);
                  },
                ),
              ],
            ),

            const Spacer(),

            // Azan library button
            Padding(
              padding: const EdgeInsets.all(20),
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => _showAzanLibrary(context, controller),
                  icon: const Icon(Icons.library_music_rounded),
                  label: const Text('Browse Azan Library'),
                ),
              ),
            ).animate().fadeIn(delay: 600.ms),

            const SizedBox(height: 20),
          ],
        );
      }),
    );
  }

  void _showAzanLibrary(BuildContext context, AzanController controller) {
    showModalBottomSheet(
      context: context,
      builder: (ctx) => Obx(
        () => ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.azanLibrary.length,
          itemBuilder: (context, index) {
            final azan = controller.azanLibrary[index];
            final isSelected = controller.selectedAzan.value?.id == azan.id;
            return ListTile(
              leading: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.primary
                      : AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.music_note_rounded,
                  color: isSelected ? Colors.white : AppColors.primary,
                ),
              ),
              title: Text(azan.name),
              subtitle: Text(azan.reciter),
              trailing: isSelected
                  ? const Icon(
                      Icons.check_circle_rounded,
                      color: AppColors.primary,
                    )
                  : null,
              onTap: () {
                controller.selectAzan(azan);
                Navigator.pop(ctx);
              },
            );
          },
        ),
      ),
    );
  }
}
