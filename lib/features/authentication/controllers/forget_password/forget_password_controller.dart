import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:shopping_store/features/authentication/screens/password_configuration/reset_password.dart';
import 'package:shopping_store/utils/helpers/helper_functions.dart';
import 'package:shopping_store/utils/helpers/network_manager.dart';
import 'package:shopping_store/utils/popups/full_screen_loader.dart';

import '../../../../utils/constants/image_strings.dart';

class ForgetPasswordController extends GetxController {
  static ForgetPasswordController get instance => Get.find();

  /// Variables
  final email = TextEditingController();
  GlobalKey<FormState> forgetPasswordFormKey = GlobalKey<FormState>();

  /// Late initialization for GetStorage
  late final GetStorage _storage;

  @override
  void onInit() {
    super.onInit();
    _storage = GetStorage(); // ✅ Safe initialization
  }

  /// Send Reset Password Email (Simulated)
  sendPasswordResetEmail() async {
    try {
      // Start Loading
      HkFullScreenLoader.openLoadingDialog(
          'Processing your request...', HkImages.docerAnimation);

      // Check Internet Connection (optional)
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        HkFullScreenLoader.stopLoading();
        return;
      }

      // Form Validation
      if (!forgetPasswordFormKey.currentState!.validate()) {
        HkFullScreenLoader.stopLoading();
        return;
      }

      // Simulate sending email by checking if user exists
      final users = _storage.read('users') ?? [];
      final userIndex = users.indexWhere(
          (u) => (u['Email'] as String).toLowerCase() == email.text.trim().toLowerCase());

      if (userIndex == -1) {
        HkFullScreenLoader.stopLoading();
        HkHelperFunctions.errorSnackBar(
            title: 'Error', message: 'User not found');
        return;
      }

      // Remove Loader
      HkFullScreenLoader.stopLoading();

      // Show Success Message
      HkHelperFunctions.successSnackBar(
          title: 'Email Sent',
          message: 'Password reset link simulated. Redirecting...');

      // Redirect
      Get.to(() => ResetPasswordScreen(email: email.text.trim()));
    } catch (e) {
      HkFullScreenLoader.stopLoading();
      HkHelperFunctions.errorSnackBar(
          title: 'Oh Snap!', message: e.toString());
    }
  }

  /// Resend Password Reset Email (Simulated)
  resendPasswordResetEmail(String emailText) async {
    try {
      // Start Loading
      HkFullScreenLoader.openLoadingDialog(
          'Processing your request...', HkImages.docerAnimation);

      // Check Internet Connection
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        HkFullScreenLoader.stopLoading();
        return;
      }

      // Simulate sending email
      final users = _storage.read('users') ?? [];
      final userIndex = users.indexWhere(
          (u) => (u['Email'] as String).toLowerCase() == emailText.trim().toLowerCase());

      if (userIndex == -1) {
        HkFullScreenLoader.stopLoading();
        HkHelperFunctions.errorSnackBar(
            title: 'Error', message: 'User not found');
        return;
      }

      // Remove Loader
      HkFullScreenLoader.stopLoading();

      HkHelperFunctions.successSnackBar(
          title: 'Email Sent',
          message: 'Password reset link simulated. Check your account.');
    } catch (e) {
      HkFullScreenLoader.stopLoading();
      HkHelperFunctions.errorSnackBar(
          title: 'Oh Snap!', message: e.toString());
    }
  }
}
