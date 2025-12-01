class BannerModel {
  final int id;
  final String imageUrl;
  final bool active;

  BannerModel({
    required this.id,
    required this.imageUrl,
    required this.active,
  });

  /// Create model from backend JSON
  factory BannerModel.fromJson(Map<String, dynamic> json) {
    return BannerModel(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()) ?? 0,
      imageUrl: json['image'] ?? json['imageUrl'] ?? '',
      active: json['active'] == null ? true : (json['active'] is bool ? json['active'] : json['active'].toString().toLowerCase() == 'true'),
    );
  }

  /// Optional: convert back to json (if needed)
  Map<String, dynamic> toJson() => {
        'id': id,
        'image': imageUrl,
        'active': active,
      };
}
