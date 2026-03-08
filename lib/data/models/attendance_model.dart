/// Attendance model for prayer tracking
class AttendanceModel {
  final String id;
  final String userId;
  final String masjidId;
  final String prayerName;
  final DateTime date;
  final bool attended;
  final DateTime createdAt;

  AttendanceModel({
    required this.id,
    required this.userId,
    required this.masjidId,
    required this.prayerName,
    required this.date,
    this.attended = true,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toJson() => {
    'id': id,
    'userId': userId,
    'masjidId': masjidId,
    'prayerName': prayerName,
    'date': date.toIso8601String(),
    'attended': attended,
    'createdAt': createdAt.toIso8601String(),
  };

  factory AttendanceModel.fromJson(Map<String, dynamic> json) =>
      AttendanceModel(
        id: json['id'] ?? '',
        userId: json['userId'] ?? '',
        masjidId: json['masjidId'] ?? '',
        prayerName: json['prayerName'] ?? '',
        date: DateTime.tryParse(json['date'] ?? '') ?? DateTime.now(),
        attended: json['attended'] ?? true,
        createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
      );
}

/// Weekly attendance stats
class AttendanceStats {
  final int totalPrayers;
  final int attendedPrayers;
  final int currentStreak;
  final int longestStreak;
  final Map<String, int> prayerCounts;
  final Map<String, int> prayerStreaks;

  AttendanceStats({
    this.totalPrayers = 0,
    this.attendedPrayers = 0,
    this.currentStreak = 0,
    this.longestStreak = 0,
    this.prayerCounts = const {},
    this.prayerStreaks = const {},
  });

  double get attendanceRate =>
      totalPrayers > 0 ? (attendedPrayers / totalPrayers) : 0.0;
}
