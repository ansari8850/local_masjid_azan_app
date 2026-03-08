/// Bank / financial details for a masjid
class BankDetailsModel {
  final String id;
  final String masjidId;
  final String bankName;
  final String accountHolderName;
  final String accountNumber;
  final String ifscCode;
  final String? upiId;
  final String? qrCodeImageUrl;
  final DateTime updatedAt;

  BankDetailsModel({
    required this.id,
    required this.masjidId,
    required this.bankName,
    required this.accountHolderName,
    required this.accountNumber,
    required this.ifscCode,
    this.upiId,
    this.qrCodeImageUrl,
    DateTime? updatedAt,
  }) : updatedAt = updatedAt ?? DateTime.now();

  BankDetailsModel copyWith({
    String? bankName,
    String? accountHolderName,
    String? accountNumber,
    String? ifscCode,
    String? upiId,
    String? qrCodeImageUrl,
  }) {
    return BankDetailsModel(
      id: id,
      masjidId: masjidId,
      bankName: bankName ?? this.bankName,
      accountHolderName: accountHolderName ?? this.accountHolderName,
      accountNumber: accountNumber ?? this.accountNumber,
      ifscCode: ifscCode ?? this.ifscCode,
      upiId: upiId ?? this.upiId,
      qrCodeImageUrl: qrCodeImageUrl ?? this.qrCodeImageUrl,
      updatedAt: DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'masjidId': masjidId,
    'bankName': bankName,
    'accountHolderName': accountHolderName,
    'accountNumber': accountNumber,
    'ifscCode': ifscCode,
    'upiId': upiId,
    'qrCodeImageUrl': qrCodeImageUrl,
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory BankDetailsModel.fromJson(Map<String, dynamic> json) =>
      BankDetailsModel(
        id: json['id'] ?? '',
        masjidId: json['masjidId'] ?? '',
        bankName: json['bankName'] ?? '',
        accountHolderName: json['accountHolderName'] ?? '',
        accountNumber: json['accountNumber'] ?? '',
        ifscCode: json['ifscCode'] ?? '',
        upiId: json['upiId'],
        qrCodeImageUrl: json['qrCodeImageUrl'],
        updatedAt: DateTime.tryParse(json['updatedAt'] ?? '') ?? DateTime.now(),
      );
}
