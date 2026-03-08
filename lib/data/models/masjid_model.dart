/// Masjid profile model
class MasjidModel {
  final String id;
  final String name;
  final String address;
  final String city;
  final String sectType;
  final String prayerMethod;
  final int jamaatDelay; // in minutes
  final String? imageUrl;
  final String? description;
  final double latitude;
  final double longitude;
  final int followersCount;
  final PrayerTimingModel prayerTimings;
  final String? azanAudioId;
  final String adminId;
  final String? phone;
  final DateTime createdAt;
  final DateTime updatedAt;

  MasjidModel({
    required this.id,
    required this.name,
    required this.address,
    required this.city,
    required this.sectType,
    required this.prayerMethod,
    this.jamaatDelay = 5,
    this.imageUrl,
    this.description,
    required this.latitude,
    required this.longitude,
    this.followersCount = 0,
    required this.prayerTimings,
    this.azanAudioId,
    required this.adminId,
    this.phone,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  MasjidModel copyWith({
    String? id,
    String? name,
    String? address,
    String? city,
    String? sectType,
    String? prayerMethod,
    int? jamaatDelay,
    String? imageUrl,
    String? description,
    double? latitude,
    double? longitude,
    int? followersCount,
    PrayerTimingModel? prayerTimings,
    String? azanAudioId,
    String? adminId,
    String? phone,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return MasjidModel(
      id: id ?? this.id,
      name: name ?? this.name,
      address: address ?? this.address,
      city: city ?? this.city,
      sectType: sectType ?? this.sectType,
      prayerMethod: prayerMethod ?? this.prayerMethod,
      jamaatDelay: jamaatDelay ?? this.jamaatDelay,
      imageUrl: imageUrl ?? this.imageUrl,
      description: description ?? this.description,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      followersCount: followersCount ?? this.followersCount,
      prayerTimings: prayerTimings ?? this.prayerTimings,
      azanAudioId: azanAudioId ?? this.azanAudioId,
      adminId: adminId ?? this.adminId,
      phone: phone ?? this.phone,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'address': address,
    'city': city,
    'sectType': sectType,
    'prayerMethod': prayerMethod,
    'jamaatDelay': jamaatDelay,
    'imageUrl': imageUrl,
    'description': description,
    'latitude': latitude,
    'longitude': longitude,
    'followersCount': followersCount,
    'prayerTimings': prayerTimings.toJson(),
    'azanAudioId': azanAudioId,
    'adminId': adminId,
    'phone': phone,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory MasjidModel.fromJson(Map<String, dynamic> json) => MasjidModel(
    id: json['id'] ?? '',
    name: json['name'] ?? '',
    address: json['address'] ?? '',
    city: json['city'] ?? '',
    sectType: json['sectType'] ?? '',
    prayerMethod: json['prayerMethod'] ?? '',
    jamaatDelay: json['jamaatDelay'] ?? 5,
    imageUrl: json['imageUrl'],
    description: json['description'],
    latitude: (json['latitude'] ?? 0).toDouble(),
    longitude: (json['longitude'] ?? 0).toDouble(),
    followersCount: json['followersCount'] ?? 0,
    prayerTimings: PrayerTimingModel.fromJson(json['prayerTimings'] ?? {}),
    azanAudioId: json['azanAudioId'],
    adminId: json['adminId'] ?? '',
    phone: json['phone'],
    createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
    updatedAt: DateTime.tryParse(json['updatedAt'] ?? '') ?? DateTime.now(),
  );
}

/// Prayer timing model with azan and iqamah times
class PrayerTimingModel {
  final String fajrAzan;
  final String fajrIqamah;
  final String sunrise;
  final String dhuhrAzan;
  final String dhuhrIqamah;
  final String asrAzan;
  final String asrIqamah;
  final String maghribAzan;
  final String maghribIqamah;
  final String ishaAzan;
  final String ishaIqamah;
  final String? jummahAzan;
  final String? jummahIqamah;

  PrayerTimingModel({
    required this.fajrAzan,
    required this.fajrIqamah,
    this.sunrise = '06:15',
    required this.dhuhrAzan,
    required this.dhuhrIqamah,
    required this.asrAzan,
    required this.asrIqamah,
    required this.maghribAzan,
    required this.maghribIqamah,
    required this.ishaAzan,
    required this.ishaIqamah,
    this.jummahAzan,
    this.jummahIqamah,
  });

  /// Get azan time for prayer name
  String getAzanTime(String prayerName) {
    switch (prayerName.toLowerCase()) {
      case 'fajr':
        return fajrAzan;
      case 'dhuhr':
        return dhuhrAzan;
      case 'asr':
        return asrAzan;
      case 'maghrib':
        return maghribAzan;
      case 'isha':
        return ishaAzan;
      case 'jummah':
        return jummahAzan ?? dhuhrAzan;
      default:
        return '00:00';
    }
  }

  /// Get iqamah time for prayer name
  String getIqamahTime(String prayerName) {
    switch (prayerName.toLowerCase()) {
      case 'fajr':
        return fajrIqamah;
      case 'dhuhr':
        return dhuhrIqamah;
      case 'asr':
        return asrIqamah;
      case 'maghrib':
        return maghribIqamah;
      case 'isha':
        return ishaIqamah;
      case 'jummah':
        return jummahIqamah ?? dhuhrIqamah;
      default:
        return '00:00';
    }
  }

  /// Get all prayer times as list
  List<Map<String, String>> toList() {
    return [
      {'name': 'Fajr', 'azan': fajrAzan, 'iqamah': fajrIqamah},
      {'name': 'Sunrise', 'azan': sunrise, 'iqamah': '-'},
      {'name': 'Dhuhr', 'azan': dhuhrAzan, 'iqamah': dhuhrIqamah},
      {'name': 'Asr', 'azan': asrAzan, 'iqamah': asrIqamah},
      {'name': 'Maghrib', 'azan': maghribAzan, 'iqamah': maghribIqamah},
      {'name': 'Isha', 'azan': ishaAzan, 'iqamah': ishaIqamah},
    ];
  }

  PrayerTimingModel copyWith({
    String? fajrAzan,
    String? fajrIqamah,
    String? sunrise,
    String? dhuhrAzan,
    String? dhuhrIqamah,
    String? asrAzan,
    String? asrIqamah,
    String? maghribAzan,
    String? maghribIqamah,
    String? ishaAzan,
    String? ishaIqamah,
    String? jummahAzan,
    String? jummahIqamah,
  }) {
    return PrayerTimingModel(
      fajrAzan: fajrAzan ?? this.fajrAzan,
      fajrIqamah: fajrIqamah ?? this.fajrIqamah,
      sunrise: sunrise ?? this.sunrise,
      dhuhrAzan: dhuhrAzan ?? this.dhuhrAzan,
      dhuhrIqamah: dhuhrIqamah ?? this.dhuhrIqamah,
      asrAzan: asrAzan ?? this.asrAzan,
      asrIqamah: asrIqamah ?? this.asrIqamah,
      maghribAzan: maghribAzan ?? this.maghribAzan,
      maghribIqamah: maghribIqamah ?? this.maghribIqamah,
      ishaAzan: ishaAzan ?? this.ishaAzan,
      ishaIqamah: ishaIqamah ?? this.ishaIqamah,
      jummahAzan: jummahAzan ?? this.jummahAzan,
      jummahIqamah: jummahIqamah ?? this.jummahIqamah,
    );
  }

  Map<String, dynamic> toJson() => {
    'fajrAzan': fajrAzan,
    'fajrIqamah': fajrIqamah,
    'sunrise': sunrise,
    'dhuhrAzan': dhuhrAzan,
    'dhuhrIqamah': dhuhrIqamah,
    'asrAzan': asrAzan,
    'asrIqamah': asrIqamah,
    'maghribAzan': maghribAzan,
    'maghribIqamah': maghribIqamah,
    'ishaAzan': ishaAzan,
    'ishaIqamah': ishaIqamah,
    'jummahAzan': jummahAzan,
    'jummahIqamah': jummahIqamah,
  };

  factory PrayerTimingModel.fromJson(Map<String, dynamic> json) =>
      PrayerTimingModel(
        fajrAzan: json['fajrAzan'] ?? '05:00',
        fajrIqamah: json['fajrIqamah'] ?? '05:15',
        sunrise: json['sunrise'] ?? '06:15',
        dhuhrAzan: json['dhuhrAzan'] ?? '12:30',
        dhuhrIqamah: json['dhuhrIqamah'] ?? '12:45',
        asrAzan: json['asrAzan'] ?? '15:45',
        asrIqamah: json['asrIqamah'] ?? '16:00',
        maghribAzan: json['maghribAzan'] ?? '18:30',
        maghribIqamah: json['maghribIqamah'] ?? '18:35',
        ishaAzan: json['ishaAzan'] ?? '20:00',
        ishaIqamah: json['ishaIqamah'] ?? '20:15',
        jummahAzan: json['jummahAzan'],
        jummahIqamah: json['jummahIqamah'],
      );
}
