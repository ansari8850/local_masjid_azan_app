/// User model supporting both Masjid and Namazi roles
class UserModel {
  final String id;
  final String fullName;
  final String email;
  final String phone;
  final String role; // 'masjid' or 'namazi'
  final String? avatarUrl;
  final String? masjidId; // Only for masjid admin
  final List<String> followedMasjids; // Only for namazi
  final String? favouriteMasjidId; // Only for namazi
  final DateTime createdAt;
  final DateTime updatedAt;

  UserModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.role,
    this.avatarUrl,
    this.masjidId,
    this.followedMasjids = const [],
    this.favouriteMasjidId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  bool get isMasjidAdmin => role == 'masjid';
  bool get isNamazi => role == 'namazi';

  UserModel copyWith({
    String? id,
    String? fullName,
    String? email,
    String? phone,
    String? role,
    String? avatarUrl,
    String? masjidId,
    List<String>? followedMasjids,
    String? favouriteMasjidId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      role: role ?? this.role,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      masjidId: masjidId ?? this.masjidId,
      followedMasjids: followedMasjids ?? this.followedMasjids,
      favouriteMasjidId: favouriteMasjidId ?? this.favouriteMasjidId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'fullName': fullName,
    'email': email,
    'phone': phone,
    'role': role,
    'avatarUrl': avatarUrl,
    'masjidId': masjidId,
    'followedMasjids': followedMasjids,
    'favouriteMasjidId': favouriteMasjidId,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    id: json['id'] ?? '',
    fullName: json['fullName'] ?? '',
    email: json['email'] ?? '',
    phone: json['phone'] ?? '',
    role: json['role'] ?? 'namazi',
    avatarUrl: json['avatarUrl'],
    masjidId: json['masjidId'],
    followedMasjids: List<String>.from(json['followedMasjids'] ?? []),
    favouriteMasjidId: json['favouriteMasjidId'],
    createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
    updatedAt: DateTime.tryParse(json['updatedAt'] ?? '') ?? DateTime.now(),
  );
}
