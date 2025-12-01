import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shopping_store/features/shop/models/brand_model.dart';

class BrandRepository extends GetxController {
  static BrandRepository get instance => Get.find();

  /// Your Python backend URL
  final String baseUrl = "http://192.168.0.101:8000/api/core";

  /// -----------------------------------------
  /// Fetch All Brands
  /// -----------------------------------------
  Future<List<BrandModel>> getAllBrands() async {
    try {
      final url = Uri.parse("$baseUrl/brands/");
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        return data.map((json) => BrandModel.fromJson(json)).toList();
      } else {
        throw "Failed to load brands";
      }
    } catch (e) {
      throw "Error fetching brands: $e";
    }
  }

  /// -----------------------------------------
  /// Get Brands For Specific Category
  /// -----------------------------------------
  Future<List<BrandModel>> getBrandsForCategory(String categoryId) async {
    try {
      final url = Uri.parse("$baseUrl/brands/by-category/$categoryId/");
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final List jsonData = jsonDecode(response.body);
        return jsonData.map((json) => BrandModel.fromJson(json)).toList();
      } else {
        throw "Failed to load brands for category";
      }
    } catch (e) {
      throw "Error: $e";
    }
  }

  /// -----------------------------------------
  /// Dummy Upload (Optional)
  /// -----------------------------------------
  Future<void> uploadDummyBrands(List<BrandModel> brands) async {
    try {
      for (var brand in brands) {
        final url = Uri.parse("$baseUrl/brands/create/");
        await http.post(url, body: brand.toJson());
      }
    } catch (e) {
      throw "Error uploading brands: $e";
    }
  }
}
