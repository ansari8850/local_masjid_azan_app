import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../azan/controllers/azan_controller.dart';

class UploadAzanScreen extends StatelessWidget {
  const UploadAzanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final azanController = Get.find<AzanController>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(title: const Text('Azan Audio Library')),
      body: Obx(() {
        if (azanController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: azanController.azanLibrary.length,
          itemBuilder: (context, index) {
            final azan = azanController.azanLibrary[index];
            final isSelected = azanController.selectedAzan.value?.id == azan.id;
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primary.withValues(alpha: isDark ? 0.2 : 0.08)
                    : (isDark ? AppColors.cardDark : AppColors.cardLight),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isSelected
                      ? AppColors.primary
                      : (isDark
                            ? AppColors.dividerDark
                            : AppColors.dividerLight),
                  width: isSelected ? 2 : 1,
                ),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                leading: Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    gradient: isSelected ? AppColors.islamicGradient : null,
                    color: isSelected
                        ? null
                        : AppColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    isSelected
                        ? Icons.music_note_rounded
                        : Icons.music_note_outlined,
                    color: isSelected ? Colors.white : AppColors.primary,
                  ),
                ),
                title: Text(
                  azan.name,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: isSelected ? AppColors.primary : null,
                  ),
                ),
                subtitle: Text(
                  azan.reciter,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                trailing: isSelected
                    ? Container(
                        padding: const EdgeInsets.all(6),
                        decoration: const BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.check,
                          color: Colors.white,
                          size: 16,
                        ),
                      )
                    : null,
                onTap: () => azanController.selectAzan(azan),
              ),
            ).animate().fadeIn(
              duration: 400.ms,
              delay: Duration(milliseconds: index * 80),
            );
          },
        );
      }),
    );
  }
}
