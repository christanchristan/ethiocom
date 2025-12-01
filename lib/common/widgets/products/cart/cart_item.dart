import 'package:flutter/material.dart';
import 'package:shopping_store/features/shop/models/cart_item_model.dart';

import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/helpers/helper_functions.dart';
import '../../texts/brand_title_text_with_verify_icon.dart';
import '../../texts/product_title.dart';

class HkCartItem extends StatelessWidget {
  const HkCartItem({
    super.key,
    required this.cartItem,
  });

  final CartItemModel cartItem;

  @override
  Widget build(BuildContext context) {
    final dark = HkHelperFunctions.isDarkMode(context);

    // Build full image URL for network loading
    final imageUrl = (cartItem.image ?? '').startsWith('http')
        ? cartItem.image!
        : "http://192.168.0.101:8000${cartItem.image ?? ''}"; // Replace with your backend base URL

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Product Image
        Container(
          height: 60,
          width: 60,
          padding: const EdgeInsets.all(HkSizes.sm),
          decoration: BoxDecoration(
            color: dark ? HkColors.darkerGrey : HkColors.light,
            borderRadius: BorderRadius.circular(12),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                // Show fallback icon if image fails to load
                return const Icon(
                  Icons.broken_image,
                  size: 40,
                  color: Colors.grey,
                );
              },
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return const Center(
                  child: CircularProgressIndicator(strokeWidth: 2),
                );
              },
            ),
          ),
        ),

        const SizedBox(width: HkSizes.spaceBtwItems),

        /// Product Title, Brand, Variations
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HkBrandTitleWithVerifyIcon(title: cartItem.brandName ?? ''),
              HkProductTitleText(title: cartItem.title ?? '', maxLines: 1),

              /// Selected attributes (size/color/etc)
              if (cartItem.selectedVariation != null &&
                  cartItem.selectedVariation!.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: HkSizes.xs),
                  child: Text.rich(
                    TextSpan(
                      children: cartItem.selectedVariation!.entries.map(
                        (e) => TextSpan(
                          children: [
                            TextSpan(
                              text: '${e.key}: ',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            TextSpan(
                              text: '${e.value} ',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ).toList(),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
