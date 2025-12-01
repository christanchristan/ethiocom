import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shopping_store/common/widgets/shimmer/shimmer_effect.dart';

import '../../../../../common/widgets/custom_shapes/containers/circular_container.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../controllers/banner_controller.dart';

class HkPromoSlider extends StatelessWidget {
  const HkPromoSlider({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BannerController());

    return Obx(() {
      // Loading shimmer effect
      if (controller.isLoading.value) {
        return const HkShimmerEffect(width: double.infinity, height: 190);
      }

      // No banners found
      if (controller.banners.isEmpty) {
        return const Center(
          child: Text('No Data Found!'),
        );
      }

      return Column(
        children: [
          SizedBox(
            height: 190,
            child: PageView.builder(
              itemCount: controller.banners.length,
              onPageChanged: controller.updatePageIndicator,
              itemBuilder: (context, index) {
                final banner = controller.banners[index];
                final imageUrl = banner.firstImage; // ✅ Use firstImage getter

                // Show placeholder if URL is empty
                if (imageUrl.isEmpty) {
                  return Container(
                    width: double.infinity,
                    height: 190,
                    color: Colors.grey.shade300,
                    child: const Center(
                      child: Icon(Icons.image_not_supported,
                          size: 50, color: Colors.grey),
                    ),
                  );
                }

                // Banner image with tap action
                return GestureDetector(
                  onTap: () {
                    if (banner.targetScreen.isNotEmpty) {
                      Get.toNamed(banner.targetScreen);
                    }
                  },
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      imageUrl,
                      width: double.infinity,
                      height: 190,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, progress) {
                        if (progress == null) return child;
                        return const Center(
                          child: CircularProgressIndicator(),
                        );
                      },
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey.shade300,
                          child: const Center(
                            child: Icon(Icons.image_not_supported,
                                size: 50, color: Colors.grey),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: HkSizes.spaceBtwItems),
          // Page indicator
          Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(
                controller.banners.length,
                (i) => HkCircularContainer(
                  width: 20,
                  height: 4,
                  margin: const EdgeInsets.only(right: 10),
                  backgroundColor:
                      (controller.carouselCurrentIndex.value == i)
                          ? HkColors.primary
                          : HkColors.grey,
                ),
              ),
            ),
          ),
        ],
      );
    });
  }
}
