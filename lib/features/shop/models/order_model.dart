import 'package:shopping_store/features/authentication/models/address_model.dart';
import 'package:shopping_store/utils/helpers/helper_functions.dart';
import '../../../utils/constants/enums.dart';
import 'cart_item_model.dart';

class OrderModel {
  final String id;
  final String userId;
  final OrderStatus status;
  final double totalAmount;
  final DateTime orderDate;
  final String paymentMethod;
  final AddressModel? address;
  final DateTime? deliveryDate;
  final List<CartItemModel> items;

  OrderModel({
    required this.id,
    this.userId = '',
    required this.status,
    required this.items,
    required this.totalAmount,
    required this.orderDate,
    this.paymentMethod = 'Paypal',
    this.address,
    this.deliveryDate,
  });

  String get formattedOrderDate => HkHelperFunctions.getFormattedDate(orderDate);

  String get formattedDeliveryDate =>
      deliveryDate != null ? HkHelperFunctions.getFormattedDate(deliveryDate!) : '';

  String get orderStatusText => status == OrderStatus.delivered
      ? 'Delivered'
      : status == OrderStatus.shipped
          ? 'Shipment on the way'
          : 'Processing';

  /// Convert OrderModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'Id': id,
      'UserId': userId,
      'Status': status.toString(), // Enum to string
      'TotalAmount': totalAmount,
      'OrderDate': orderDate.toIso8601String(),
      'PaymentMethod': paymentMethod,
      'Address': address?.toJson(),
      'DeliveryDate': deliveryDate?.toIso8601String(),
      'Items': items.map((item) => item.toJson()).toList(),
    };
  }

  /// Create OrderModel from JSON
  factory OrderModel.fromJson(Map<String, dynamic> data) {
    return OrderModel(
      id: data['Id'] as String,
      userId: data['UserId'] as String? ?? '',
      status: OrderStatus.values.firstWhere(
          (element) => element.toString() == data['Status'],
          orElse: () => OrderStatus.processing),
      totalAmount: (data['TotalAmount'] as num).toDouble(),
      orderDate: DateTime.parse(data['OrderDate'] as String),
      paymentMethod: data['PaymentMethod'] as String? ?? 'Paypal',
      address: data['Address'] != null
          ? AddressModel.fromMap(Map<String, dynamic>.from(data['Address']))
          : null,
      deliveryDate: data['DeliveryDate'] != null
          ? DateTime.parse(data['DeliveryDate'] as String)
          : null,
      items: data['Items'] != null
          ? (data['Items'] as List<dynamic>)
              .map((item) => CartItemModel.fromJson(Map<String, dynamic>.from(item)))
              .toList()
          : [],
    );
  }
}
