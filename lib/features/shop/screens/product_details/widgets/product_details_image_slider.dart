import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:shopping_store/features/shop/controllers/product/images_controller.dart';
import 'package:shopping_store/utils/helpers/helper_functions.dart';

import '../../../../../common/widgets/appbar/appbar.dart';
import '../../../../../common/widgets/custom_shapes/curved_edges/curved_edges_widget.dart';
import '../../../../../common/widgets/images/rounded_image.dart';
import '../../../../../common/widgets/products/favourite_icon/favourite_icon.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../models/product_model.dart';

class HkProductImageSlider extends StatelessWidget {
  const HkProductImageSlider({
    super.key,
    required this.product,
  });

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ImagesController());

    // Get all product images
    final images = controller.getAllProductImages(product);

    // Initialize selectedProductImage if empty
    if (images.isNotEmpty && controller.selectedProductImage.value.isEmpty) {
      controller.selectedProductImage.value = images[0];
    }

    final dark = HkHelperFunctions.isDarkMode(context);

    return HkCurvedEdgesWidget(
      child: Container(
        color: dark ? HkColors.darkerGrey : HkColors.light,
        child: Stack(
          children: [
            /// Main Large Image
            SizedBox(
              height: 400,
              child: Padding(
                padding: const EdgeInsets.all(HkSizes.productImageRadius * 2),
                child: Center(
                  child: Obx(() {
                    final image = controller.selectedProductImage.value;
                    return GestureDetector(
                      onTap: () => controller.showEnlargeImage(image),
                      child: image.isNotEmpty
                          ? CachedNetworkImage(
                              imageUrl: image,
                              progressIndicatorBuilder: (context, url, progress) =>
                                  CircularProgressIndicator(
                                color: HkColors.primary,
                                value: progress.progress,
                              ),
                              errorWidget: (context, url, error) =>
                                  const Icon(Icons.error),
                            )
                          : const Icon(Icons.image_not_supported, size: 100),
                    );
                  }),
                ),
              ),
            ),

            /// Image Slider
            if (images.isNotEmpty)
              Positioned(
                right: 0,
                left: HkSizes.defaultSpace,
                bottom: 30,
                child: SizedBox(
                  height: 80,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    shrinkWrap: true,
                    physics: const AlwaysScrollableScrollPhysics(),
                    separatorBuilder: (context, index) => const SizedBox(
                      width: HkSizes.spaceBtwItems,
                    ),
                    itemCount: images.length,
                    itemBuilder: (context, index) => Obx(() {
                      final imageSelected =
                          controller.selectedProductImage.value == images[index];
                      return HkRoundedImage(
                        width: 80,
                       
                        onPressed: () =>
                            controller.selectedProductImage.value = images[index],
                        backgroundColor: dark ? HkColors.dark : HkColors.white,
                        border: Border.all(
                            color:
                                imageSelected ? HkColors.primary : Colors.transparent),
                        padding: const EdgeInsets.all(HkSizes.sm),
                        imageUrl: images[index],
                      );
                    }),
                  ),
                ),
              ),

            /// AppBar Icons
            HkAppBar(
              showBackArrow: true,
              actions: [
                HkFavouriteIcon(productId: product.pid.toString()),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
