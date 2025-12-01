import 'package:flutter/material.dart';
import 'package:shopping_store/common/styles/spacing_styles.dart';

import '../../../utils/constants/sizes.dart';
import '../../../utils/constants/text_strings.dart';
import '../../../utils/helpers/helper_functions.dart';

class SuccessScreen extends StatelessWidget {
  final String image, title, subtitle;
  final VoidCallback onPress;
  const SuccessScreen({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
    required this.onPress,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          // Keep original padding and add bottom padding correctly
          padding: HkSpacingStyle.paddingWithAppBarHeight.add(
            const EdgeInsets.only(bottom: 40),
          ),
          child: Column(
            children: [
              /// Image
              Image(
                image: AssetImage(image),
                width: HkHelperFunctions.screenWidth() * 0.6,
              ),
              const SizedBox(height: HkSizes.spaceBtwSections),

              /// Title & Subtitle
              Text(
                title,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: HkSizes.spaceBtwItems),
              Text(
                subtitle,
                style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: HkSizes.spaceBtwSections),

              /// Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onPress,
                  child: const Text(HkTexts.hkContinue),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
