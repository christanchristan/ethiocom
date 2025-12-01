import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:shopping_store/features/personalization/controllers/user_controller.dart';
import 'package:shopping_store/features/personalization/screens/profile/profile.dart';
import 'package:shopping_store/utils/constants/image_strings.dart';
import 'package:shopping_store/utils/helpers/helper_functions.dart';
import 'package:shopping_store/utils/popups/full_screen_loader.dart';

import '../../../utils/helpers/network_manager.dart';

class UpdateNameController extends GetxController {
  static UpdateNameController get instance => Get.find();

  /// Variables
  final firstName = TextEditingController();
  final lastName = TextEditingController();
  final userController = UserController.instance;
  GlobalKey<FormState> updateUserNameFormKey = GlobalKey<FormState>();

  @override
  void onInit() {
    super.onInit();
    initializeNames();
  }

  /// Initialize text fields with current user's names
  Future<void> initializeNames() async {
    firstName.text = userController.currentUser.value.firstName;
    lastName.text = userController.currentUser.value.lastName;
  }

  /// Update user's first and last name locally
  Future<void> updateUserName() async {
    try {
      HkFullScreenLoader.openLoadingDialog(
        'We are updating your information...',
        HkImages.docerAnimation,
      );

      // Optional: Check internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        HkFullScreenLoader.stopLoading();
        HkHelperFunctions.warningSnackBar(
          title: 'No Internet',
          message: 'Please check your internet connection.',
        );
        return;
      }

      // Form validation
      if (!updateUserNameFormKey.currentState!.validate()) {
        HkFullScreenLoader.stopLoading();
        return;
      }

      // Update user locally via UserController
      userController.currentUser.update((user) {
        if (user != null) {
          user.firstName = firstName.text.trim();
          user.lastName = lastName.text.trim();
        }
      });
      userController.currentUser.refresh();

      // Save to local storage
      await userController.saveUserRecord(userController.currentUser.value);

      HkFullScreenLoader.stopLoading();

      HkHelperFunctions.successSnackBar(
        title: 'Congratulations',
        message: 'Your name has been updated',
      );

      // Navigate back
      Get.off(() => const ProfileScreen());
    } catch (e) {
      HkFullScreenLoader.stopLoading();
      HkHelperFunctions.errorSnackBar(
        title: 'Oh Snap!',
        message: e.toString(),
      );
    }
  }
}
