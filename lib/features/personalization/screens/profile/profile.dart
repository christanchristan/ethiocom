import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:shopping_store/common/widgets/appbar/appbar.dart';
import 'package:shopping_store/common/widgets/images/circular_image.dart';
import 'package:shopping_store/common/widgets/texts/section_heading.dart';
import 'package:shopping_store/features/personalization/screens/profile/widgets/change_name.dart';
import 'package:shopping_store/features/personalization/screens/profile/widgets/profile_menu.dart';
import '../../../../common/widgets/shimmer/shimmer_effect.dart';
import '../../../../utils/constants/image_strings.dart';
import '../../../../utils/constants/sizes.dart';
import '../../controllers/user_controller.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = UserController.instance;

    return Scaffold(
      appBar: const HkAppBar(
        showBackArrow: true,
        title: Text('Profile'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(HkSizes.defaultSpace).add(
            const EdgeInsets.only(bottom: 40),
          ),
          child: Column(
            children: [
              /// Profile Picture
              SizedBox(
                width: double.infinity,
                child: Column(
                  children: [
                    Obx(() {
                      final networkImage = controller.currentUser.value.profilePicture;
                      final image = networkImage.isNotEmpty ? networkImage : HkImages.user;
                      return controller.imageUploading.value
                          ? const HkShimmerEffect(width: 80, height: 80, radius: 80)
                          : HkCircularImage(
                              image: image,
                              height: 80,
                              width: 80,
                              isNetworkImage: networkImage.isNotEmpty,
                            );
                    }),
                    TextButton(
                      onPressed: () => controller.uploadUserProfilePicture(),
                      child: const Text('Change Profile Picture'),
                    )
                  ],
                ),
              ),
              const SizedBox(height: HkSizes.spaceBtwItems / 2),

              const Divider(),
              const SizedBox(height: HkSizes.spaceBtwItems),

              /// Profile Information
              const HkSectionHeading(title: 'Profile Information'),
              const SizedBox(height: HkSizes.spaceBtwItems),

              Obx(() => HkProfileMenu(
                    title: 'Name',
                    value: controller.currentUser.value.fullName,
                    onPressed: () => Get.to(() => const ChangeName()),
                  )),
              Obx(() => HkProfileMenu(
                    title: 'Username',
                    value: controller.currentUser.value.username,
                    onPressed: () {},
                  )),

              const HkSectionHeading(title: 'Personal Information'),
              const SizedBox(height: HkSizes.spaceBtwItems),

              Obx(() => HkProfileMenu(
                    title: 'User ID',
                    value: controller.currentUser.value.id,
                    onPressed: () {},
                    icon: Iconsax.copy,
                  )),
              Obx(() => HkProfileMenu(
                    title: 'E-mail',
                    value: controller.currentUser.value.email,
                    onPressed: () {},
                  )),
              Obx(() => HkProfileMenu(
                    title: 'Phone Number',
                    value: controller.currentUser.value.phoneNumber,
                    onPressed: () {},
                  )),
              HkProfileMenu(title: 'Gender', value: 'Male', onPressed: () {}),
              HkProfileMenu(title: 'Date of Birth', value: '22-September, 2003', onPressed: () {}),

              const Divider(),
              const SizedBox(height: HkSizes.spaceBtwItems),

              /// Close Account Button
              Center(
                child: TextButton(
                  onPressed: () {
                    // Show confirmation dialog before deleting
                    Get.defaultDialog(
                      title: 'Delete Account',
                      middleText: 'Are you sure you want to delete your account? This action cannot be undone.',
                      textCancel: 'Cancel',
                      textConfirm: 'Delete',
                      confirmTextColor: Colors.white,
                      onConfirm: () async {
                        Get.back(); // Close dialog
                        await controller.deleteUserAccount(); // Call delete method
                      },
                      onCancel: () {},
                    );
                  },
                  child: const Text(
                    'Close Account',
                    style: TextStyle(color: Colors.red),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
