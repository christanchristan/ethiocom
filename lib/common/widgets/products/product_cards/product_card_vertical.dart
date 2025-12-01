import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shopping_store/common/styles/shadows.dart';
import 'package:shopping_store/common/widgets/images/rounded_image.dart';
import 'package:shopping_store/common/widgets/products/product_price_text.dart';
import 'package:shopping_store/common/widgets/texts/brand_title_text_with_verify_icon.dart';
import 'package:shopping_store/common/widgets/texts/product_title.dart';
import 'package:shopping_store/features/shop/controllers/product/product_controller.dart';
import 'package:shopping_store/features/shop/models/product_model.dart';
import 'package:shopping_store/features/shop/screens/product_details/product_details.dart';
import 'package:shopping_store/utils/constants/colors.dart';
import 'package:shopping_store/utils/constants/enums.dart';
import 'package:shopping_store/utils/constants/image_strings.dart';
import 'package:shopping_store/utils/constants/sizes.dart';
import 'package:shopping_store/utils/helpers/helper_functions.dart';

import '../../button/add_to_cart_button.dart';
import '../../custom_shapes/containers/rounded_container.dart';
import '../favourite_icon/favourite_icon.dart';

class HkProductCardVertical extends StatelessWidget {
  final ProductModel product;
  const HkProductCardVertical({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final controller = ProductController.instance;
    final salePercentage = controller.calculateSalePercentage(product.price, product.salePrice);
    final dark = HkHelperFunctions.isDarkMode(context);

    // Dynamic width for GridView
    final double cardWidth = (MediaQuery.of(context).size.width / 2) - HkSizes.spaceBtwItems * 1.5;

    return GestureDetector(
      onTap: () {
        Get.to(() => ProductDetailsScreen(product: product));
      },
      child: Container(
        width: cardWidth,
        padding: const EdgeInsets.all(1),
        decoration: BoxDecoration(
          boxShadow: [HkShadowStyle.verticalProductShadow],
          borderRadius: BorderRadius.circular(HkSizes.productImageRadius),
          color: dark ? HkColors.darkerGrey : HkColors.white,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// Thumbnail + Sale Tag + Favourite Icon
            HkRoundedContainer(
              height: cardWidth,
              width: cardWidth,
              padding: const EdgeInsets.all(HkSizes.sm),
              backgroundColor: dark ? HkColors.dark : HkColors.light,
              child: Stack(
                children: [
                  Center(
                    child: HkRoundedImage(
                     imageUrl: product.pImages.isNotEmpty ? product.pImages[0] : HkImages.productImage1,
                      applyImageRadius: true,
                     
                    ),
                  ),
                  if (salePercentage != null)
                    Positioned(
                      top: 8,
                      left: 8,
                      child: HkRoundedContainer(
                        radius: HkSizes.sm,
                        backgroundColor: HkColors.secondary.withOpacity(0.8),
                        padding: const EdgeInsets.symmetric(horizontal: HkSizes.sm, vertical: HkSizes.xs),
                        child: Text(
                          '$salePercentage%',
                          style: Theme.of(context).textTheme.labelLarge!.apply(color: HkColors.black),
                        ),
                      ),
                    ),
                  Positioned(
                    right: 0,
                    top: 0,
                    child: HkFavouriteIcon(productId: product.pid),
                  ),
                ],
              ),
            ),

            const SizedBox(height: HkSizes.spaceBtwItems / 2),

            /// Product Details
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: HkSizes.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HkProductTitleText(title: product.title, smallSize: true),
                  const SizedBox(height: HkSizes.spaceBtwItems / 2),
                  HkBrandTitleWithVerifyIcon(title: product.title ?? ''),
                ],
              ),
            ),

            const SizedBox(height: HkSizes.spaceBtwItems / 2),

            /// Price and Add to Cart
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: HkSizes.sm, vertical: HkSizes.xs),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (product.productType == ProductType.single.toString() && product.price > 0)
                          Text(
                            product.price.toStringAsFixed(2),
                            style: Theme.of(context).textTheme.bodyMedium!.copyWith(decoration: TextDecoration.lineThrough),
                          ),
                        HkProductPriceText(price: controller.getProductPrice(product)),
                      ],
                    ),
                  ),
                  ProductCardAddToCartButton(product: product),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
