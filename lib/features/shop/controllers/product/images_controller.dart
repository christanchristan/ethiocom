import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shopping_store/features/shop/models/product_model.dart';
import 'package:shopping_store/utils/constants/sizes.dart';

class ImagesController extends GetxController {
  static ImagesController get instance => Get.find();

  /// Selected image URL
  RxString selectedProductImage = ''.obs;

  /// Get all product images from API
  List<String> getAllProductImages(ProductModel product) {
    // If API has no images, use empty placeholder
    final List<String> images =
        product.pImages.isNotEmpty ? List.from(product.pImages) : [];

    // Assign first image as selected or empty string if none
    selectedProductImage.value =
        images.isNotEmpty ? images.first : '';

    return images;
  }

  /// Show enlarged image popup
  void showEnlargeImage(String image) {
    if (image.isEmpty) return;

    Get.to(
      fullscreenDialog: true,
      () => Dialog.fullscreen(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                  vertical: HkSizes.defaultSpace * 2,
                  horizontal: HkSizes.defaultSpace),
              child: CachedNetworkImage(
                imageUrl: image,
                placeholder: (context, url) =>
                    const CircularProgressIndicator(),
                errorWidget: (context, url, error) =>
                    const Icon(Icons.broken_image),
              ),
            ),
            const SizedBox(height: HkSizes.spaceBtwSections),
            Align(
              alignment: Alignment.bottomCenter,
              child: SizedBox(
                width: 150,
                child: OutlinedButton(
                  onPressed: () => Get.back(),
                  child: const Text('Close'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
