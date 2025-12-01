import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shopping_store/features/shop/controllers/product/all_products_controller.dart';
import 'package:shopping_store/features/shop/models/category_model.dart';
import 'package:shopping_store/features/shop/models/product_model.dart';
import 'package:shopping_store/utils/constants/sizes.dart';
import 'package:shopping_store/common/widgets/brands/brand_show_case.dart';
import 'package:shopping_store/common/widgets/shimmer/boxes_shimmer.dart';
import 'package:shopping_store/common/widgets/shimmer/list_tile_shimmer.dart';

class HkCategoryTab extends StatelessWidget {
  const HkCategoryTab({super.key, required this.category});

  final CategoryModel category;

  @override
  Widget build(BuildContext context) {
    final controller = AllProductsController.instance;

    return FutureBuilder<List<ProductModel>>(
      future: controller.getAllProducts().then((allProducts) {
        // Filter products by category (assuming product.category is String or int matching category.id)
        return allProducts
            .where((p) => p.category.toString() == category.id.toString())
            .toList();
      }),
      builder: (BuildContext context, AsyncSnapshot<List<ProductModel>> snapshot) {
        const loader = Column(
          children: [
            HkListTileShimmer(),
            SizedBox(height: HkSizes.spaceBtwItems),
            HkBoxesShimmer(),
            SizedBox(height: HkSizes.spaceBtwItems),
          ],
        );

        // Loader
        if (snapshot.connectionState == ConnectionState.waiting) {
          return loader;
        }

        // Error
        if (snapshot.hasError) {
          return Center(
            child: Text(
              'Error: ${snapshot.error}',
              style: const TextStyle(color: Colors.red),
            ),
          );
        }

        // No products
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(
            child: Text('No products found in this category'),
          );
        }

        // Record Found
        final products = snapshot.data!;

        return ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 1, // Single showcase per category
          itemBuilder: (context, index) {
            return HkBrandShowcase(
                title: [category.title], // needs list<String> // Use category.title as display name
              images: products.map((e) => e.pImages.isNotEmpty ? e.pImages[0] : '').toList(),
            );
          },
        );
      },
    );
  }
}
