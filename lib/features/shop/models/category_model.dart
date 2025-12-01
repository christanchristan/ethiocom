class CategoryModel {
  final int id;
  final String cid;
  final String title;
  final String image;

  CategoryModel({
    required this.id,
    required this.cid,
    required this.title,
    required this.image,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    // Fix local server URL for Android Emulator
    String rawImage = json['image'] ?? '';

    // Convert 127.0.0.1 → 10.0.2.2 (Android Emulator fix)
    if (rawImage.contains("127.0.0.1")) {
      rawImage = rawImage.replaceFirst("127.0.0.1", "10.0.2.2");
    }

    return CategoryModel(
      id: json['id'],
      cid: json['cid'],
      title: json['title'],
      image: rawImage,
    );
  }
}
