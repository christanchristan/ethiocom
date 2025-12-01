import 'package:get/get.dart';
import 'package:shopping_store/data/dummy_brands.dart';
import 'package:shopping_store/data/dummy_products.dart'; // Add this import
import 'package:shopping_store/features/shop/models/brand_model.dart';
import 'package:shopping_store/features/shop/models/product_model.dart';

class BrandController extends GetxController {
  static BrandController get instance => Get.find();

  var featuredBrands = <BrandModel>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    loadLocalBrands();
    super.onInit();
  }

  /// TEMPORARY: Load brands from local list
  void loadLocalBrands() {
    isLoading(true);

    Future.delayed(const Duration(milliseconds: 500), () {
     
      isLoading(false);
    });
  }

  /// TEMPORARY: Return products by brand locally
  Future<List<ProductModel>> getBrandProducts({required String brandId}) async {
    // Simulate a delay like a real API call
    await Future.delayed(const Duration(milliseconds: 500));

    // Filter products from DummyProducts based on vendor (or brandId)
    final products = DummyProducts.list
        .where((p) => p.vendor.toString() == brandId)
        .toList();

    return products;
  }
}
