/// Event model for masjid events
class EventModel {
  final String id;
  final String masjidId;
  final String masjidName;
  final String title;
  final String description;
  final String? imageUrl;
  final DateTime eventDate;
  final String eventTime;
  final String? endTime;
  final EventType type;
  final String? location;
  final bool isRecurring;
  final DateTime createdAt;
  final bool isActive;

  EventModel({
    required this.id,
    required this.masjidId,
    required this.masjidName,
    required this.title,
    required this.description,
    this.imageUrl,
    required this.eventDate,
    required this.eventTime,
    this.endTime,
    this.type = EventType.other,
    this.location,
    this.isRecurring = false,
    DateTime? createdAt,
    this.isActive = true,
  }) : createdAt = createdAt ?? DateTime.now();

  bool get isUpcoming => eventDate.isAfter(DateTime.now());
  bool get isToday {
    final now = DateTime.now();
    return eventDate.year == now.year &&
        eventDate.month == now.month &&
        eventDate.day == now.day;
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'masjidId': masjidId,
    'masjidName': masjidName,
    'title': title,
    'description': description,
    'imageUrl': imageUrl,
    'eventDate': eventDate.toIso8601String(),
    'eventTime': eventTime,
    'endTime': endTime,
    'type': type.name,
    'location': location,
    'isRecurring': isRecurring,
    'createdAt': createdAt.toIso8601String(),
    'isActive': isActive,
  };

  factory EventModel.fromJson(Map<String, dynamic> json) => EventModel(
    id: json['id'] ?? '',
    masjidId: json['masjidId'] ?? '',
    masjidName: json['masjidName'] ?? '',
    title: json['title'] ?? '',
    description: json['description'] ?? '',
    imageUrl: json['imageUrl'],
    eventDate: DateTime.tryParse(json['eventDate'] ?? '') ?? DateTime.now(),
    eventTime: json['eventTime'] ?? '',
    endTime: json['endTime'],
    type: EventType.values.firstWhere(
      (e) => e.name == json['type'],
      orElse: () => EventType.other,
    ),
    location: json['location'],
    isRecurring: json['isRecurring'] ?? false,
    createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
    isActive: json['isActive'] ?? true,
  );
}

enum EventType {
  jummah,
  eidPrayer,
  taraweeh,
  quranClass,
  bayan,
  nikah,
  janaza,
  fundraiser,
  other,
}

extension EventTypeExtension on EventType {
  String get displayName {
    switch (this) {
      case EventType.jummah:
        return 'Jummah Prayer';
      case EventType.eidPrayer:
        return 'Eid Prayer';
      case EventType.taraweeh:
        return 'Taraweeh';
      case EventType.quranClass:
        return 'Quran Class';
      case EventType.bayan:
        return 'Bayan';
      case EventType.nikah:
        return 'Nikah';
      case EventType.janaza:
        return 'Janaza';
      case EventType.fundraiser:
        return 'Fundraiser';
      case EventType.other:
        return 'Other';
    }
  }
}
