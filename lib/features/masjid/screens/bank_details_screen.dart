import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/models.dart';
import '../controllers/masjid_controller.dart';

/// Masjid Financial Information screen
/// Admins can add/edit bank, UPI, and QR code details
class BankDetailsScreen extends StatefulWidget {
  const BankDetailsScreen({super.key});

  @override
  State<BankDetailsScreen> createState() => _BankDetailsScreenState();
}

class _BankDetailsScreenState extends State<BankDetailsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _bankNameC = TextEditingController();
  final _holderNameC = TextEditingController();
  final _accountC = TextEditingController();
  final _ifscC = TextEditingController();
  final _upiC = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadExisting();
  }

  void _loadExisting() {
    final controller = Get.find<MasjidController>();
    final details = controller.bankDetails.value;
    if (details != null) {
      _bankNameC.text = details.bankName;
      _holderNameC.text = details.accountHolderName;
      _accountC.text = details.accountNumber;
      _ifscC.text = details.ifscCode;
      _upiC.text = details.upiId ?? '';
    }
  }

  @override
  void dispose() {
    _bankNameC.dispose();
    _holderNameC.dispose();
    _accountC.dispose();
    _ifscC.dispose();
    _upiC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<MasjidController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Payment Details'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header info
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: AppColors.islamicGradient,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    const Icon(
                      Icons.account_balance_rounded,
                      color: Colors.white,
                      size: 40,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Financial Information',
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Add your bank details so donors can contribute easily',
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        color: Colors.white70,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ).animate().fadeIn(duration: 400.ms),

              const SizedBox(height: 24),
              Text(
                'Bank Details',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),

              _buildField(
                _bankNameC,
                'Bank Name',
                Icons.account_balance,
                'e.g. State Bank of India',
              ),
              _buildField(
                _holderNameC,
                'Account Holder Name',
                Icons.person,
                'e.g. Masjid Trust',
              ),
              _buildField(
                _accountC,
                'Account Number',
                Icons.numbers,
                'Enter account number',
                keyboard: TextInputType.number,
              ),
              _buildField(_ifscC, 'IFSC Code', Icons.code, 'e.g. SBIN0001234'),

              const SizedBox(height: 20),
              Text(
                'UPI Details',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),

              _buildField(
                _upiC,
                'UPI ID',
                Icons.qr_code_scanner,
                'e.g. masjidname@upi',
                required: false,
              ),

              const SizedBox(height: 16),

              // QR Code upload placeholder
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.3),
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Icon(
                      Icons.qr_code_2_rounded,
                      size: 48,
                      color: AppColors.primary.withValues(alpha: 0.5),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Upload QR Code Image',
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Tap to browse',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Save button
              SizedBox(
                width: double.infinity,
                height: 54,
                child: Obx(
                  () => ElevatedButton.icon(
                    onPressed: controller.isLoading.value ? null : _save,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    icon: controller.isLoading.value
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(Icons.save_rounded),
                    label: Text(
                      controller.isLoading.value ? 'Saving...' : 'Save Details',
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField(
    TextEditingController c,
    String label,
    IconData icon,
    String hint, {
    TextInputType keyboard = TextInputType.text,
    bool required = true,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: c,
        keyboardType: keyboard,
        validator: required
            ? (v) => (v == null || v.isEmpty) ? 'Required' : null
            : null,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          prefixIcon: Icon(icon, color: AppColors.primary),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
          filled: true,
        ),
      ),
    );
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final controller = Get.find<MasjidController>();
    final masjidId = controller.currentMasjid.value?.id ?? 'masjid_1';

    controller.saveBankDetails(
      BankDetailsModel(
        id: 'bank_$masjidId',
        masjidId: masjidId,
        bankName: _bankNameC.text.trim(),
        accountHolderName: _holderNameC.text.trim(),
        accountNumber: _accountC.text.trim(),
        ifscCode: _ifscC.text.trim(),
        upiId: _upiC.text.trim().isEmpty ? null : _upiC.text.trim(),
      ),
    );
  }
}
