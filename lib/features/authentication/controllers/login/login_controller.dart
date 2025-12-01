import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

import 'package:shopping_store/features/authentication/models/user_model.dart';
import 'package:shopping_store/features/personalization/controllers/user_controller.dart';
import 'package:shopping_store/utils/helpers/helper_functions.dart';
import 'package:shopping_store/utils/popups/full_screen_loader.dart';
import '../../../../utils/constants/image_strings.dart';

class LoginController extends GetxController {
  static LoginController get instance => Get.find();

  /// Reactive variables
  final rememberMe = false.obs;
  final hidePassword = true.obs;

  /// Controllers
  final email = TextEditingController();
  final password = TextEditingController();
  GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();
  final userController = Get.put(UserController());

  /// Late initialization for GetStorage
  late final GetStorage localStorage;

  @override
  void onInit() {
    super.onInit();
    localStorage = GetStorage(); // ✅ Safe initialization

    // Pre-fill login if "Remember Me" was selected
    email.text = localStorage.read('REMEMBER_ME_EMAIL') ?? '';
    password.text = localStorage.read('REMEMBER_ME_PASSWORD') ?? '';
  }

  /// Email & Password Login (API)
  Future<void> emailAndPasswordSignIn() async {
    try {
      HkFullScreenLoader.openLoadingDialog(
          'Logging you in...', HkImages.docerAnimation);

      // Form validation
      if (!loginFormKey.currentState!.validate()) {
        HkFullScreenLoader.stopLoading();
        return;
      }

      // API request
      final url = Uri.parse('http://192.168.0.101:8000/api/user/login/');
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email.text.trim(),
          'password': password.text.trim(),
        }),
      );

      HkFullScreenLoader.stopLoading();

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        // Save user to controller
        final user = data['user'];
        final loggedInUser = UserModel(
          id: user['id'].toString(),
          firstName: user['username'], // Adjust if firstName exists
          lastName: '', // Optional
          username: user['username'],
          email: user['email'],
          password: password.text.trim(),
          phoneNumber: user['phone'] ?? '',
          profilePicture: '', // Optional
        );

        userController.currentUser.value = loggedInUser;

        // Save token in local storage if needed
        localStorage.write('USER_TOKEN', data['token']);

        // Save "Remember Me"
        if (rememberMe.value) {
          localStorage.write('REMEMBER_ME_EMAIL', email.text.trim());
          localStorage.write('REMEMBER_ME_PASSWORD', password.text.trim());
        }

        // Redirect to home
        Get.offAllNamed('/home');
      } else {
        final error = jsonDecode(response.body);
        HkHelperFunctions.errorSnackBar(
            title: 'Login Failed',
            message: error['message'] ?? 'Invalid credentials');
      }
    } catch (e) {
      HkFullScreenLoader.stopLoading();
      HkHelperFunctions.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    }
  }

  /// Simulated Google Sign-In (No API)
  Future<void> googleSignIn() async {
    try {
      HkFullScreenLoader.openLoadingDialog(
          'Logging you in...', HkImages.docerAnimation);

      // Simulate Google user
      final userId = DateTime.now().millisecondsSinceEpoch.toString();
      final googleUser = UserModel(
        id: userId,
        firstName: 'Google',
        lastName: 'User',
        password: 'User',
        username: 'googleuser$userId',
        email: 'googleuser$userId@example.com',
        phoneNumber: '',
        profilePicture: '',
      );

      final users = localStorage.read('users') ?? [];
      users.add(googleUser.toJson());
      localStorage.write('users', users);

      userController.currentUser.value = googleUser;

      HkFullScreenLoader.stopLoading();
      Get.offAllNamed('/home');
    } catch (e) {
      HkFullScreenLoader.stopLoading();
      HkHelperFunctions.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    }
  }
}
