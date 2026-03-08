/// Azan audio model
class AzanAudioModel {
  final String id;
  final String name;
  final String reciter;
  final String audioUrl;
  final Duration? duration;
  final bool isDefault;
  final String? thumbnailUrl;

  AzanAudioModel({
    required this.id,
    required this.name,
    required this.reciter,
    required this.audioUrl,
    this.duration,
    this.isDefault = false,
    this.thumbnailUrl,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'reciter': reciter,
    'audioUrl': audioUrl,
    'duration': duration?.inSeconds,
    'isDefault': isDefault,
    'thumbnailUrl': thumbnailUrl,
  };

  factory AzanAudioModel.fromJson(Map<String, dynamic> json) => AzanAudioModel(
    id: json['id'] ?? '',
    name: json['name'] ?? '',
    reciter: json['reciter'] ?? '',
    audioUrl: json['audioUrl'] ?? '',
    duration: json['duration'] != null
        ? Duration(seconds: json['duration'])
        : null,
    isDefault: json['isDefault'] ?? false,
    thumbnailUrl: json['thumbnailUrl'],
  );
}
