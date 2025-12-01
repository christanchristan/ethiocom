import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shopping_store/features/shop/models/product_model.dart';
import 'package:shopping_store/features/shop/controllers/product/product_controller.dart';
import 'package:shopping_store/data/repositories/product_repository.dart';
import 'package:shopping_store/utils/helpers/helper_functions.dart';
import '../../../../utils/constants/enums.dart';

class ProductController extends GetxController {
  static ProductController get instance => Get.find();

  final isLoading = false.obs;
  RxList<ProductModel> featuredProducts = <ProductModel>[].obs;
  final productRepository = Get.put(ProductRepository());

  @override
  void onInit() {
    super.onInit();
    fetchFeaturedProducts();
  }

  /// Fetch limited featured products
  void fetchFeaturedProducts() async {
    try {
      isLoading.value = true;
      final products = await productRepository.getFeaturedProducts();
      featuredProducts.assignAll(products);
    } catch (e) {
      HkHelperFunctions.errorSnackBar(
          title: 'Oh Snap!', message: e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  /// Fetch all products
  Future<List<ProductModel>> fetchAllProducts() async {
    try {
      final products = await productRepository.getAllProducts();
      return products;
    } catch (e) {
      HkHelperFunctions.errorSnackBar(
          title: 'Oh Snap!', message: e.toString());
      return [];
    }
  }

  /// -------------------- PRICE FIX ---------------------
  /// Null-safe handling for salePrice + price
  String getProductPrice(ProductModel product) {
    double priceToUse;

    if (product.productType == ProductType.single.toString()) {
      // If sale price exists and > 0 → use it
      if (product.salePrice != null && product.salePrice! > 0) {
        priceToUse = product.salePrice!;
      } 
      else {
        priceToUse = product.price; // <-- price is non-null
      }
    } else {
      // Variable products (your original logic)
      priceToUse = product.price;
    }

    return priceToUse.toStringAsFixed(2);
  }

  /// Calculate discount percentage
  String? calculateSalePercentage(double originalPrice, double? salePrice) {
    if (salePrice == null || salePrice <= 0.0) return null;
    if (originalPrice <= 0.0) return null;

    final percentage =
        ((originalPrice - salePrice) / originalPrice) * 100;

    return percentage.toStringAsFixed(1);
  }

  /// Check stock status
  String getProductStockStatus(int stock) {
    return stock > 0 ? 'In Stock' : 'Out of Stock';
  }
}
