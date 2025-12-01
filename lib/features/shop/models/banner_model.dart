class BannerModel {
  /// List of image URLs
  final List<String> imageUrls;
  final String targetScreen;
  final bool active;

  BannerModel({
    required this.imageUrls,
    required this.targetScreen,
    required this.active,
  });

  /// Helper to get the first image or empty string if none
  String get firstImage => imageUrls.isNotEmpty ? imageUrls[0] : '';

  /// Empty model
  static BannerModel empty() =>
      BannerModel(imageUrls: [], targetScreen: '', active: false);

  /// Convert to JSON (for uploading if needed)
  Map<String, dynamic> toJson() {
    return {
      'ImageUrls': imageUrls,
      'TargetScreen': targetScreen,
      'Active': active,
    };
  }

  /// Parse JSON from your Python backend
  factory BannerModel.fromJson(Map<String, dynamic> json) {
    // Convert p_images / ImageUrl / images to List<String>
    List<String> images = [];
    if (json['p_images'] != null && json['p_images'] is List) {
      images = List<String>.from(json['p_images']);
    } else if (json['ImageUrl'] != null) {
      images = [json['ImageUrl']];
    } else if (json['imageUrl'] != null) {
      images = [json['imageUrl']];
    }

    return BannerModel(
      imageUrls: images,
      targetScreen: json['TargetScreen'] ??
          json['target'] ??
          json['screen'] ??
          '',
      active: json['Active'] is bool
          ? json['Active']
          : (json['Active'].toString().toLowerCase() == 'true'),
    );
  }
}
