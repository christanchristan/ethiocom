import 'package:flutter/material.dart';
import 'package:shopping_store/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:shopping_store/common/widgets/images/rounded_image.dart';
import 'package:shopping_store/common/widgets/products/favourite_icon/favourite_icon.dart';
import 'package:shopping_store/common/widgets/products/product_price_text.dart';
import 'package:shopping_store/common/widgets/texts/brand_title_text_with_verify_icon.dart';
import 'package:shopping_store/common/widgets/texts/product_title.dart';
import 'package:shopping_store/utils/helpers/helper_functions.dart';

import '../../../../features/shop/controllers/product/product_controller.dart';
import '../../../../features/shop/models/product_model.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';
import '../../button/add_to_cart_button.dart';

class HkProductCardHorizontal extends StatelessWidget {
  const HkProductCardHorizontal({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final controller = ProductController.instance;
    final dark = HkHelperFunctions.isDarkMode(context);

    /// Correct sale %
    final salePercentage = controller.calculateSalePercentage(
      product.price,
      product.salePrice,
    );

    return Container(
      width: 310,
      padding: const EdgeInsets.all(1),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(HkSizes.productImageRadius),
        color: dark ? HkColors.darkerGrey : HkColors.lightContainer,
      ),
      child: Row(
        children: [
          /// LEFT SIDE — IMAGE + TAG + FAV
          HkRoundedContainer(
            height: 120,
            padding: const EdgeInsets.all(HkSizes.sm),
            backgroundColor: dark ? HkColors.dark : HkColors.light,
            child: Stack(
              children: [
                /// Product Image
                SizedBox(
                  width: 120,
                  height: 120,
                  child: HkRoundedImage(
                    imageUrl: product.pImages.isNotEmpty ? product.pImages[0] : '',
                    applyImageRadius: true,
                  ),
                ),

                /// Sale Tag
                if (salePercentage != null)
                  Positioned(
                    top: 12,
                    child: HkRoundedContainer(
                      radius: HkSizes.sm,
                      backgroundColor: HkColors.secondary.withOpacity(0.8),
                      padding: const EdgeInsets.symmetric(
                        horizontal: HkSizes.sm,
                        vertical: HkSizes.xs,
                      ),
                      child: Text(
                        '$salePercentage%',
                        style: Theme.of(context)
                            .textTheme
                            .labelLarge!
                            .apply(color: HkColors.black),
                      ),
                    ),
                  ),

                /// Favourite Icon
                Positioned(
                  right: 0,
                  top: 0,
                  child: HkFavouriteIcon(
                    productId: product.pid.toString(),
                  ),
                )
              ],
            ),
          ),

          /// RIGHT SIDE — INFO + PRICE + ADD TO CART
          SizedBox(
            width: 172,
            child: Padding(
              padding: const EdgeInsets.only(top: HkSizes.sm, left: HkSizes.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Product Title
                  HkProductTitleText(
                    title: product.title ?? '',
                    smallSize: true,
                  ),

                  const SizedBox(height: HkSizes.spaceBtwItems / 2),

                  /// Brand (optional)
                  if (product.title != null)
                    HkBrandTitleWithVerifyIcon(
                      title: product.title!,
                    ),

                  const Spacer(),

                  /// Price + Add Button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      /// Price Section
                      Flexible(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            /// Old Price
                            if (product.salePrice != null &&
                                product.salePrice! < product.price)
                              Text(
                                '${product.price}',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium!
                                    .apply(
                                      decoration: TextDecoration.lineThrough,
                                    ),
                              ),

                            /// New Price
                            HkProductPriceText(
                              price: controller.getProductPrice(product),
                            ),
                          ],
                        ),
                      ),

                      /// Add To Cart Button
                      ProductCardAddToCartButton(product: product),
                    ],
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
