import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shopping_store/features/authentication/controllers/onboarding/onboarding_controller.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/device/device_utility.dart';

class OnBoardingSkip extends StatelessWidget {
  const OnBoardingSkip({super.key});

  @override
  Widget build(BuildContext context) {
    // Use Get.find instead of Get.put to avoid creating multiple instances
    final controller = Get.find<OnBoardingController>();

    // Ensure this widget is used inside a Stack
    return Align(
      alignment: Alignment.topRight,
      child: Padding(
        padding: EdgeInsets.only(
          top: HkDeviceUtils.getAppBarHeight(),
          right: HkSizes.defaultSpace,
        ),
        child: TextButton(
          onPressed: () => controller.skipPage(),
          child: const Text('Skip'),
        ),
      ),
    );
  }
}
