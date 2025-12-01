import 'package:get/get.dart';
import 'package:shopping_store/data/repositories/product_repository.dart';
import 'package:shopping_store/features/shop/models/product_model.dart';
import 'package:shopping_store/utils/helpers/helper_functions.dart';

class AllProductsController extends GetxController {
  static AllProductsController get instance => Get.find();

  final repository = ProductRepository.instance;

  final RxString selectedSortOption = 'Name'.obs;
  final RxList<ProductModel> products = <ProductModel>[].obs;

  /// Fetch all products from the API
  Future<void> fetchAllProducts() async {
    try {
      final fetchedProducts = await repository.getAllProducts();
      assignProducts(fetchedProducts);
    } catch (e) {
      HkHelperFunctions.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    }
  }

  /// Sort products based on selected option
  void sortProducts(String sortOption) {
    selectedSortOption.value = sortOption;

    switch (selectedSortOption.value) {
      case 'Name':
        products.sort((a, b) => a.title.compareTo(b.title));
        break;

      
      default:
        products.sort((a, b) => a.title.compareTo(b.title));
    }
  }

Future<List<ProductModel>> getAllProducts() async {
  try {
    final fetchedProducts = await repository.getAllProducts();
    assignProducts(fetchedProducts);
    return fetchedProducts;
  } catch (e) {
    HkHelperFunctions.errorSnackBar(
      title: 'Oh Snap!',
      message: e.toString(),
    );
    return [];
  }
}

  /// Assign products to the controller
  void assignProducts(List<ProductModel> products) {
    this.products.assignAll(products);
    sortProducts('Name');
  }
}
