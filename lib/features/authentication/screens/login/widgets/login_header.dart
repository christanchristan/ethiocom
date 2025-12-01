import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../utils/constants/image_strings.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';
import '../../../../../utils/helpers/helper_functions.dart';
import '../../../../../navigation_menu.dart'; // make sure this path is correct

class HkLoginHeader extends StatelessWidget {
  const HkLoginHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final dark = HkHelperFunctions.isDarkMode(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Back Arrow Row
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                // Navigate to NavigationMenu
                Get.offAll(() => const NavigationMenu());
              },
            ),
            const SizedBox(width: 8),
            // App Logo
            Image(
              height: 80,
              image: AssetImage(dark ? HkImages.lightAppLogo : HkImages.darkAppLogo),
            ),
          ],
        ),
        const SizedBox(height: HkSizes.spaceBtwItems),
        Text(
          HkTexts.loginTitle,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: HkSizes.sm),
        Text(
          HkTexts.loginSubTitle,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}
