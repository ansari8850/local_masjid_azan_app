/// Donation campaign model
class DonationModel {
  final String id;
  final String masjidId;
  final String masjidName;
  final String title;
  final String description;
  final double targetAmount;
  final double raisedAmount;
  final String? imageUrl;
  final DateTime startDate;
  final DateTime? endDate;
  final bool isActive;
  final DateTime createdAt;

  DonationModel({
    required this.id,
    required this.masjidId,
    required this.masjidName,
    required this.title,
    required this.description,
    required this.targetAmount,
    this.raisedAmount = 0,
    this.imageUrl,
    DateTime? startDate,
    this.endDate,
    this.isActive = true,
    DateTime? createdAt,
  }) : startDate = startDate ?? DateTime.now(),
       createdAt = createdAt ?? DateTime.now();

  double get progressPercent =>
      targetAmount > 0 ? (raisedAmount / targetAmount).clamp(0.0, 1.0) : 0.0;

  bool get isCompleted => raisedAmount >= targetAmount;

  String get remainingAmount =>
      (targetAmount - raisedAmount).clamp(0, targetAmount).toStringAsFixed(0);

  Map<String, dynamic> toJson() => {
    'id': id,
    'masjidId': masjidId,
    'masjidName': masjidName,
    'title': title,
    'description': description,
    'targetAmount': targetAmount,
    'raisedAmount': raisedAmount,
    'imageUrl': imageUrl,
    'startDate': startDate.toIso8601String(),
    'endDate': endDate?.toIso8601String(),
    'isActive': isActive,
    'createdAt': createdAt.toIso8601String(),
  };

  factory DonationModel.fromJson(Map<String, dynamic> json) => DonationModel(
    id: json['id'] ?? '',
    masjidId: json['masjidId'] ?? '',
    masjidName: json['masjidName'] ?? '',
    title: json['title'] ?? '',
    description: json['description'] ?? '',
    targetAmount: (json['targetAmount'] ?? 0).toDouble(),
    raisedAmount: (json['raisedAmount'] ?? 0).toDouble(),
    imageUrl: json['imageUrl'],
    startDate: DateTime.tryParse(json['startDate'] ?? '') ?? DateTime.now(),
    endDate: json['endDate'] != null
        ? DateTime.tryParse(json['endDate'])
        : null,
    isActive: json['isActive'] ?? true,
    createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
  );
}
