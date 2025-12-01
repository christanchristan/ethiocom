
import 'package:shopping_store/features/shop/models/product_attribute_model.dart';
import 'package:shopping_store/features/shop/models/product_variation_model.dart';

class ProductModel {
  String pid; // matches API field
  String title;
  String? description;
  double price;
  double? salePrice;
  int? category; // API gives integer
  int? vendor;
  String productStatus;
  bool featured;
  List<String> pImages;
  List<dynamic> reviews;
  double? averageRating;
  String productType; // Optional, keep for internal logic
  List<ProductAttributeModel>? productAttributes;
  List<ProductVariationModel>? productVariations;

  ProductModel({
    required this.pid,
    required this.title,
    this.description,
    required this.price,
    this.salePrice,
    this.category,
    this.vendor,
    required this.productStatus,
    required this.featured,
    required this.pImages,
    required this.reviews,
    this.productAttributes,
    this. productVariations,
    this.averageRating,
    this.productType = 'single',
  });

  // Factory constructor to create ProductModel from JSON
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      pid: json['pid'] ?? '',
      title: json['title'] ?? '',
      description: json['description'],
      price: double.tryParse(json['price']?.toString() ?? '0.0') ?? 0.0,
      salePrice: double.tryParse(json['sale_price']?.toString() ?? '0.0') ?? 0.0,
      category: json['category'],
      vendor: json['vendor'],
      productStatus: json['product_status'] ?? '',
      featured: json['featured'] ?? false,
      pImages: json['p_images'] != null
    ? List<String>.from(json['p_images'])
    : [],
      reviews: json['reviews'] ?? [],
      averageRating: json['average_rating'] != null
          ? double.tryParse(json['average_rating'].toString())
          : null,
      productType: json['product_type'] ?? 'single',
     
      
    );
  }

  // Convert to JSON (optional, if needed for POST/PUT)
  Map<String, dynamic> toJson() {
    return {
      'pid': pid,
      'title': title,
      'description': description,
      'price': price,
      'sale_price': salePrice,
      'category': category,
      'vendor': vendor,
      'product_status': productStatus,
      'featured': featured,
      'p_images': pImages,
      'reviews': reviews,
      'average_rating': averageRating,
      'product_type': productType,
    };
  }

  // Empty product placeholder
  static ProductModel empty() {
    return ProductModel(
      pid: '',
      title: '',
      price: 0.0,
      productStatus: '',
      featured: false,
      pImages: [],
      reviews: [],
    );
  }
}
