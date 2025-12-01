class BannerModel {
  final String imageUrl;
  final String targetScreen;
  final bool active;

  BannerModel({
    required this.imageUrl,
    required this.targetScreen,
    required this.active,
  });

  /// Empty model
  static BannerModel empty() =>
      BannerModel(imageUrl: '', targetScreen: '', active: false);

  /// Convert to JSON (for uploading if needed)
  Map<String, dynamic> toJson() {
    return {
      'ImageUrl': imageUrl,
      'TargetScreen': targetScreen,
      'Active': active,
    };
  }

  /// Parse JSON from your Python backend
  factory BannerModel.fromJson(Map<String, dynamic> json) {
    return BannerModel(
      imageUrl: json['ImageUrl'] ??
          json['image'] ??
          json['imageUrl'] ??
          '',
      targetScreen:
          json['TargetScreen'] ?? json['target'] ?? json['screen'] ?? '',
      active: json['Active'] is bool
          ? json['Active']
          : json['Active'].toString().toLowerCase() == 'true',
    );
  }
}
