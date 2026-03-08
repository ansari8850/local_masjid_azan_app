import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/app_utils.dart';
import '../../../data/models/models.dart';
import '../controllers/masjid_controller.dart';

class CreateDonationScreen extends StatefulWidget {
  const CreateDonationScreen({super.key});
  @override
  State<CreateDonationScreen> createState() => _CreateDonationScreenState();
}

class _CreateDonationScreenState extends State<CreateDonationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleC = TextEditingController();
  final _descC = TextEditingController();
  final _amountC = TextEditingController();

  @override
  void dispose() {
    _titleC.dispose();
    _descC.dispose();
    _amountC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<MasjidController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Donation Campaigns')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Create New Campaign',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _titleC,
                decoration: const InputDecoration(
                  labelText: 'Campaign Name',
                  prefixIcon: Icon(Icons.campaign, color: AppColors.primary),
                ),
                validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
              ).animate().fadeIn(duration: 300.ms),
              const SizedBox(height: 14),
              TextFormField(
                controller: _descC,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  prefixIcon: Icon(Icons.description, color: AppColors.primary),
                ),
              ).animate().fadeIn(delay: 100.ms),
              const SizedBox(height: 14),
              TextFormField(
                controller: _amountC,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Target Amount (₹)',
                  prefixIcon: Icon(
                    Icons.currency_rupee_rounded,
                    color: AppColors.primary,
                  ),
                ),
                validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
              ).animate().fadeIn(delay: 200.ms),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      controller.createDonation(
                        DonationModel(
                          id: 'don_${DateTime.now().millisecondsSinceEpoch}',
                          masjidId: controller.currentMasjid.value!.id,
                          masjidName: controller.currentMasjid.value!.name,
                          title: _titleC.text,
                          description: _descC.text,
                          targetAmount: double.tryParse(_amountC.text) ?? 0,
                        ),
                      );
                      _titleC.clear();
                      _descC.clear();
                      _amountC.clear();
                      context.pop();
                    }
                  },
                  child: const Text('Create Campaign'),
                ),
              ).animate().fadeIn(delay: 300.ms),

              const SizedBox(height: 32),
              Obx(() {
                if (controller.donations.isEmpty)
                  return const SizedBox.shrink();
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Active Campaigns',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 12),
                    ...controller.donations.asMap().entries.map((entry) {
                      final d = entry.value;
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                d.title,
                                style: Theme.of(context).textTheme.titleMedium
                                    ?.copyWith(fontWeight: FontWeight.w700),
                              ),
                              const SizedBox(height: 8),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: LinearProgressIndicator(
                                  value: d.progressPercent,
                                  minHeight: 8,
                                  backgroundColor: AppColors.primarySurface,
                                  valueColor:
                                      const AlwaysStoppedAnimation<Color>(
                                        AppColors.primary,
                                      ),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    AppUtils.formatCurrency(d.raisedAmount),
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleSmall
                                        ?.copyWith(color: AppColors.primary),
                                  ),
                                  Text(
                                    AppUtils.formatCurrency(d.targetAmount),
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ).animate().fadeIn(
                        duration: 400.ms,
                        delay: Duration(milliseconds: entry.key * 100),
                      );
                    }),
                  ],
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
