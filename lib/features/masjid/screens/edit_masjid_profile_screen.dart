import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../controllers/masjid_controller.dart';

class EditMasjidProfileScreen extends StatefulWidget {
  const EditMasjidProfileScreen({super.key});
  @override
  State<EditMasjidProfileScreen> createState() =>
      _EditMasjidProfileScreenState();
}

class _EditMasjidProfileScreenState extends State<EditMasjidProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameC, _addressC, _cityC, _phoneC, _descC;
  String _selectedSect = AppStrings.sectTypes.first;
  String _selectedMethod = AppStrings.prayerMethods.first;
  int _jamaatDelay = 5;

  @override
  void initState() {
    super.initState();
    final masjid = Get.find<MasjidController>().currentMasjid.value;
    _nameC = TextEditingController(text: masjid?.name ?? '');
    _addressC = TextEditingController(text: masjid?.address ?? '');
    _cityC = TextEditingController(text: masjid?.city ?? '');
    _phoneC = TextEditingController(text: masjid?.phone ?? '');
    _descC = TextEditingController(text: masjid?.description ?? '');
    _selectedSect = masjid?.sectType ?? AppStrings.sectTypes.first;
    _selectedMethod = masjid?.prayerMethod ?? AppStrings.prayerMethods.first;
    _jamaatDelay = masjid?.jamaatDelay ?? 5;
  }

  @override
  void dispose() {
    _nameC.dispose();
    _addressC.dispose();
    _cityC.dispose();
    _phoneC.dispose();
    _descC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<MasjidController>();
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Masjid Profile')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile image placeholder
              Center(
                child: Stack(
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: AppColors.primarySurface,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.primary, width: 3),
                      ),
                      child: const Icon(
                        Icons.mosque_rounded,
                        size: 50,
                        color: AppColors.primary,
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: const BoxDecoration(
                          color: AppColors.secondary,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.camera_alt_rounded,
                          size: 18,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(duration: 400.ms),
              const SizedBox(height: 24),

              _buildField('Masjid Name', _nameC, Icons.mosque_outlined),
              _buildField('Address', _addressC, Icons.location_on_outlined),
              _buildField('City', _cityC, Icons.location_city_outlined),
              _buildField(
                'Phone',
                _phoneC,
                Icons.phone_outlined,
                inputType: TextInputType.phone,
              ),
              _buildField(
                'Description',
                _descC,
                Icons.description_outlined,
                maxLines: 3,
              ),

              const SizedBox(height: 16),
              Text('Sect Type', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: _selectedSect,
                decoration: const InputDecoration(
                  prefixIcon: Icon(
                    Icons.group_outlined,
                    color: AppColors.primary,
                  ),
                ),
                items: AppStrings.sectTypes
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (v) => setState(() => _selectedSect = v!),
              ),

              const SizedBox(height: 16),
              Text(
                'Prayer Calculation Method',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: _selectedMethod,
                isExpanded: true,
                decoration: const InputDecoration(
                  prefixIcon: Icon(
                    Icons.calculate_outlined,
                    color: AppColors.primary,
                  ),
                ),
                items: AppStrings.prayerMethods
                    .map(
                      (s) => DropdownMenuItem(
                        value: s,
                        child: Text(s, overflow: TextOverflow.ellipsis),
                      ),
                    )
                    .toList(),
                onChanged: (v) => setState(() => _selectedMethod = v!),
              ),

              const SizedBox(height: 16),
              Text(
                'Jamaat Delay (minutes)',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Slider(
                value: _jamaatDelay.toDouble(),
                min: 1,
                max: 30,
                divisions: 29,
                label: '$_jamaatDelay min',
                activeColor: AppColors.primary,
                onChanged: (v) => setState(() => _jamaatDelay = v.round()),
              ),

              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      final updated = controller.currentMasjid.value!.copyWith(
                        name: _nameC.text,
                        address: _addressC.text,
                        city: _cityC.text,
                        phone: _phoneC.text,
                        description: _descC.text,
                        sectType: _selectedSect,
                        prayerMethod: _selectedMethod,
                        jamaatDelay: _jamaatDelay,
                      );
                      controller.updateMasjidProfile(updated);
                      context.pop();
                    }
                  },
                  child: const Text('Save Changes'),
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField(
    String label,
    TextEditingController c,
    IconData icon, {
    TextInputType inputType = TextInputType.text,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: c,
        keyboardType: inputType,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: AppColors.primary),
        ),
        validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
      ),
    ).animate().fadeIn(duration: 300.ms).slideY(begin: 0.05);
  }
}
