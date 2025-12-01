import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shopping_store/common/widgets/appbar/appbar.dart';
import 'package:shopping_store/common/widgets/images/rounded_image.dart';
import 'package:shopping_store/common/widgets/products/product_cards/product_card_horizontal.dart';
import 'package:shopping_store/common/widgets/shimmer/horizontal_product_shimmer.dart';
import 'package:shopping_store/common/widgets/texts/section_heading.dart';
import 'package:shopping_store/features/shop/controllers/product/product_controller.dart';
import 'package:shopping_store/features/shop/models/category_model.dart';
import 'package:shopping_store/features/shop/screens/all_products/all_products.dart';
import 'package:shopping_store/utils/constants/sizes.dart';
import 'package:shopping_store/features/shop/models/product_model.dart';

class SubCategoriesScreen extends StatelessWidget {
  const SubCategoriesScreen({super.key, required this.category});

  final CategoryModel category;

  @override
  Widget build(BuildContext context) {
    final productController = ProductController.instance;

    return Scaffold(
      appBar: HkAppBar(
        showBackArrow: true,
        title: Text(category.title,
            style: Theme.of(context).textTheme.headlineSmall),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(HkSizes.defaultSpace),
          child: Column(
            children: [
              /// Category Banner / Image
              HkRoundedImage(
                imageUrl: category.image,
                width: double.infinity,
                applyImageRadius: true,
              ),
              const SizedBox(height: HkSizes.spaceBtwSections),

              /// Products under this category
            ],
          ),
        ),
      ),
    );
  }
}
