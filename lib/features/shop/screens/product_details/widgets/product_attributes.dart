import 'package:flutter/material.dart';
import 'package:shopping_store/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:shopping_store/common/widgets/products/product_price_text.dart';
import 'package:shopping_store/common/widgets/texts/product_title.dart';
import 'package:shopping_store/features/shop/controllers/product/product_controller.dart';
import 'package:shopping_store/features/shop/models/product_model.dart';
import 'package:shopping_store/utils/constants/colors.dart';
import 'package:shopping_store/utils/constants/sizes.dart';
import 'package:shopping_store/utils/helpers/helper_functions.dart';

class HkProductAttributes extends StatelessWidget {
  const HkProductAttributes({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final dark = HkHelperFunctions.isDarkMode(context);
    final controller = ProductController.instance;

    // Calculate sale percentage if needed
    final salePercentage = (product.salePrice != null && product.salePrice! > 0)
        ? controller.calculateSalePercentage(product.price, product.salePrice)
        : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Price Row
        Row(
          children: [
            if (salePercentage != null)
              HkRoundedContainer(
                radius: HkSizes.sm,
                backgroundColor: HkColors.secondary.withOpacity(0.8),
                padding: const EdgeInsets.symmetric(
                    horizontal: HkSizes.sm, vertical: HkSizes.xs),
                child: Text(
                  '$salePercentage%',
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge!
                      .apply(color: HkColors.black),
                ),
              ),
            const SizedBox(width: HkSizes.spaceBtwItems),

            /// Original Price
            if (product.salePrice != null && product.salePrice! > 0)
              Text(
                '\$${product.price.toStringAsFixed(0)}',
                style: Theme.of(context)
                    .textTheme
                    .titleSmall!
                    .apply(decoration: TextDecoration.lineThrough),
              ),
            if (product.salePrice != null && product.salePrice! > 0)
              const SizedBox(width: HkSizes.spaceBtwItems),

            /// Sale / Regular Price
            HkProductPriceText(
              price: controller.getProductPrice(product),
              isLarge: true,
            ),
          ],
        ),
        const SizedBox(height: HkSizes.spaceBtwItems / 1.5),

        /// Product Title
        HkProductTitleText(title: product.title),
        const SizedBox(height: HkSizes.spaceBtwItems / 1.5),

        /// Vendor Row (if available)
        if (product.vendor != null)
          Row(
            children: [
              Text(
                'Vendor: ${product.vendor}',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
      ],
    );
  }
}
