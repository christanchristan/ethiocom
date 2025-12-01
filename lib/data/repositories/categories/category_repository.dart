import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shopping_store/features/shop/models/category_model.dart';

class CategoryRepository extends GetxController {
  static CategoryRepository get instance => Get.find();

  final String baseUrl = "http://192.168.0.101:8000/api/core/categories/";

  /// Get all categories from Django backend
  Future<List<CategoryModel>> getAllCategories() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));

      if (response.statusCode == 200) {
        final data = json.decode(response.body) as List;

        return data.map((json) => CategoryModel.fromJson(json)).toList();
      } else {
        throw "Failed to load categories: ${response.statusCode}";
      }
    } catch (e) {
      throw "Error loading categories: $e";
    }
  }

  /// (Optional) Get subcategories if your backend supports it later
  Future<List<CategoryModel>> getSubCategories(String parentCid) async {
    try {
      final response = await http.get(
        Uri.parse("$baseUrl?parent=$parentCid"),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body) as List;
        return data.map((json) => CategoryModel.fromJson(json)).toList();
      } else {
        throw "Failed to load subcategories";
      }
    } catch (e) {
      throw "Error loading subcategories: $e";
    }
  }
}
