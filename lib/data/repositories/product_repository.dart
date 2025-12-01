import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../../features/shop/models/product_model.dart';

class ProductRepository extends GetxController {
  static ProductRepository get instance => Get.find();

  final String baseUrl = 'http://192.168.0.101:8000/api/core/products';

  /// Get Limited Featured Products (Python API)
  Future<List<ProductModel>> getFeaturedProducts() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/featured/'),
        headers: {
          'accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => ProductModel.fromJson(json)).toList();
      } else {
        throw 'Failed to fetch featured products. Status code: ${response.statusCode}';
      }
    } catch (e) {
      throw 'Error fetching featured products: $e';
    }
  }

  /// Get Product based on Category (Python API)
  Future<List<ProductModel>> getProductsForCategory({required String categoryId, int limit = 4}) async {
    try {
      final response = await http.get(
        Uri.parse('http://192.168.0.101:8000/api/core/categories/$categoryId/products/'),
        headers: {
          'accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);

        // Apply limit only on client side (only if limit != -1)
        final limitedData = (limit == -1) ? data : data.take(limit).toList();

        return limitedData.map((json) => ProductModel.fromJson(json)).toList();
      } else {
        throw 'Failed to fetch category products. Status code: ${response.statusCode}';
      }
    } catch (e) {
      throw 'Error fetching category products: $e';
    }
  }












  /// Get products using query
  Future<List<ProductModel>> getFavouriteProducts(List<String> productIds) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/'),
        headers: {
          'accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => ProductModel.fromJson(json)).toList();
      } else {
        throw 'Failed to fetch products. Status code: ${response.statusCode}';
      }
    } catch (e) {
      throw 'Error fetching products: $e';
    }
  }




  /// Get All Products (optional)
  Future<List<ProductModel>> getAllProducts() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/'),
        headers: {
          'accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => ProductModel.fromJson(json)).toList();
      } else {
        throw 'Failed to fetch products. Status code: ${response.statusCode}';
      }
    } catch (e) {
      throw 'Error fetching products: $e';
    }
  }

  /// Get product by ID
  Future<ProductModel?> getProductById(String pid) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/$pid/'),
        headers: {'accept': 'application/json'},
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return ProductModel.fromJson(data);
      } else {
        return null;
      }
    } catch (e) {
      throw 'Error fetching product: $e';
    }
  }
}
