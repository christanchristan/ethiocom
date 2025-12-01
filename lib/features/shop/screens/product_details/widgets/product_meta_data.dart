import 'package:flutter/material.dart';
import 'package:shopping_store/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:shopping_store/common/widgets/images/circular_image.dart';
import 'package:shopping_store/common/widgets/products/product_price_text.dart';
import 'package:shopping_store/common/widgets/texts/product_title.dart';
import 'package:shopping_store/features/shop/controllers/product/product_controller.dart';
import 'package:shopping_store/features/shop/models/product_model.dart';
import 'package:shopping_store/utils/constants/enums.dart';
import 'package:shopping_store/utils/helpers/helper_functions.dart';

import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/image_strings.dart';
import '../../../../../utils/constants/sizes.dart';

class HkProductMetaData extends StatelessWidget {
  const HkProductMetaData({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final controller = ProductController.instance;
    final dark = HkHelperFunctions.isDarkMode(context);

    // Calculate sale percentage (if salePrice exists and > 0)
    final salePercentage = (product.salePrice != null && product.salePrice! > 0)
        ? controller.calculateSalePercentage(product.price, product.salePrice)
        : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Price & Sale Price
        Row(
          children: [
            /// Sale Tag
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

            /// Sale Price / Regular Price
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

        /// Product Vendor (optional)
        Row(
          children: [
            /// Vendor Image
            HkCircularImage(
  image: (product.pImages.isNotEmpty)
      ? product.pImages.first // API image URL
      : 'assets/images/placeholder.png', // <-- local placeholder
  width: 32,
  height: 32,
  overlayColor: dark ? HkColors.white : HkColors.black,
),
            const SizedBox(width: HkSizes.spaceBtwItems / 2),

            /// Vendor Text
            Text(
              'Vendor: ${product.vendor != null ? product.vendor.toString() : 'Unknown'}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
      ],
    );
  }
}
