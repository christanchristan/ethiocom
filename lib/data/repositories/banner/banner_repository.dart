import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shopping_store/features/shop/models/banner_model.dart';

class BannerRepository extends GetxController {
  static BannerRepository get instance => Get.find();

  final String baseUrl = "http://192.168.0.101:8000/api/core/products/";

  /// Fetch banners from Python backend
  Future<List<BannerModel>> fetchBanners() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);

        return data
            .map((json) => BannerModel.fromJson(json))
            .toList();
      } else {
        throw "Server Error: ${response.statusCode}";
      }
    } catch (e) {
      throw "Failed to load banners: $e";
    }
  }

  /// No upload function – backend does NOT support uploading banners from Flutter
  Future<void> uploadDummyBanners() async {
    throw "Uploading banners is disabled. Python backend does not support it.";
  }
}
