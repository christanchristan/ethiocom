import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:get_storage/get_storage.dart';
import '../../../features/shop/models/order_model.dart';

class OrderRepository extends GetxController {
  static OrderRepository get instance => Get.find();

  final String baseUrl = 'http://192.168.0.101:8000/api';
  final GetStorage storage = GetStorage();

  /// Fetch all orders for current user from backend
  Future<List<OrderModel>> fetchUserOrders() async {
    try {
      final token = storage.read('USER_TOKEN');
      if (token == null) throw 'User not logged in';

      final url = Uri.parse('$baseUrl/orders/');
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as List;
        return data.map((e) => OrderModel.fromJson(e)).toList();
      } else {
        print("Fetch orders failed: ${response.body}");
        throw 'Failed to fetch orders';
      }
    } catch (e) {
      print("Error: $e");
      throw 'Something went wrong while fetching orders. Try again later';
    }
  }

  /// Save a new order for current user via backend
  Future<void> saveOrder(OrderModel order) async {
    try {
      final token = storage.read('USER_TOKEN');
      if (token == null) throw 'User not logged in';

      final url = Uri.parse('$baseUrl/checkout/');
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(order.toJson()),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        print('Order saved successfully');
      } else {
        print("Save order failed: ${response.body}");
        throw 'Failed to save order';
      }
    } catch (e) {
      print("Error saving order: $e");
      throw 'Something went wrong while saving order. Try again later';
    }
  }
}
