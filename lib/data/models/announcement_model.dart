/// Announcement model
class AnnouncementModel {
  final String id;
  final String masjidId;
  final String masjidName;
  final String title;
  final String description;
  final String? imageUrl;
  final AnnouncementType type;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isActive;

  AnnouncementModel({
    required this.id,
    required this.masjidId,
    required this.masjidName,
    required this.title,
    required this.description,
    this.imageUrl,
    this.type = AnnouncementType.general,
    DateTime? createdAt,
    DateTime? updatedAt,
    this.isActive = true,
  }) : createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  Map<String, dynamic> toJson() => {
    'id': id,
    'masjidId': masjidId,
    'masjidName': masjidName,
    'title': title,
    'description': description,
    'imageUrl': imageUrl,
    'type': type.name,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
    'isActive': isActive,
  };

  factory AnnouncementModel.fromJson(Map<String, dynamic> json) =>
      AnnouncementModel(
        id: json['id'] ?? '',
        masjidId: json['masjidId'] ?? '',
        masjidName: json['masjidName'] ?? '',
        title: json['title'] ?? '',
        description: json['description'] ?? '',
        imageUrl: json['imageUrl'],
        type: AnnouncementType.values.firstWhere(
          (e) => e.name == json['type'],
          orElse: () => AnnouncementType.general,
        ),
        createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
        updatedAt: DateTime.tryParse(json['updatedAt'] ?? '') ?? DateTime.now(),
        isActive: json['isActive'] ?? true,
      );
}

enum AnnouncementType { general, prayerUpdate, jummah, event, urgent }
