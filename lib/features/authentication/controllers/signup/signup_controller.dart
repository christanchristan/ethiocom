import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:shopping_store/features/authentication/models/user_model.dart';
import 'package:shopping_store/features/authentication/screens/signup/verify_email.dart';
import 'package:shopping_store/utils/helpers/helper_functions.dart';
import 'package:shopping_store/utils/helpers/network_manager.dart';
import 'package:shopping_store/utils/popups/full_screen_loader.dart';
import '../../../../utils/constants/image_strings.dart';

class SignupController extends GetxController {
  static SignupController get instance => Get.find();

  /// Variables
  final hidePassword = true.obs; // observing for hiding/showing password
  final privacyPolicy = true.obs; // observing for privacyPolicy checkbox
  final email = TextEditingController();
  final firstName = TextEditingController();
  final lastName = TextEditingController();
  final username = TextEditingController();
  final password = TextEditingController();
  final password2 = TextEditingController();
  final bio = TextEditingController();
  final phoneNumber = TextEditingController();
  final state = TextEditingController();
  final country = TextEditingController();

  GlobalKey<FormState> signupFormKey = GlobalKey<FormState>();
  final _storage = GetStorage();

  /// -- SIGNUP
  Future<void> signup() async {
    try {
      // Start Loading
      HkFullScreenLoader.openLoadingDialog(
          'We are processing your information...', HkImages.docerAnimation);

      // Check Internet Connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        HkFullScreenLoader.stopLoading();
        HkHelperFunctions.errorSnackBar(
            title: 'No Internet', message: 'Please check your connection');
        return;
      }

      // Form Validation
      if (!signupFormKey.currentState!.validate()) {
        HkFullScreenLoader.stopLoading();
        return;
      }

      // Privacy Policy Check
      if (!privacyPolicy.value) {
        HkFullScreenLoader.stopLoading();
        HkHelperFunctions.warningSnackBar(
            title: 'Accept privacy Policy',
            message:
                'In order to create account, you must accept the Privacy Policy & Terms of Use.');
        return;
      }

      // Build API request
      final url = Uri.parse('http://192.168.0.101:8000/api/user/register/');
      final body = jsonEncode({
        "email": email.text.trim(),
        "username": username.text.trim(),
        "password": password.text.trim(),
        "password2": password2.text.trim(),
        "bio": bio.text.trim(),
        "phone": phoneNumber.text.trim(),
        "state": state.text.trim(),
        "country": country.text.trim(),
      });

      // Send POST request
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: body,
      );

      HkFullScreenLoader.stopLoading();

      // Handle response
      if (response.statusCode == 201 || response.statusCode == 200) {
        final data = jsonDecode(response.body);

        // Map API response to UserModel
        final user = data['user'] ?? data; // adjust based on API response
        final newUser = UserModel(
          id: user['id'].toString(),
          firstName: firstName.text.trim(),
          lastName: lastName.text.trim(),
          username: user['username'] ?? username.text.trim(),
          email: user['email'],
          password: password.text.trim(),
          phoneNumber: phoneNumber.text.trim(),
          profilePicture: '', // Optional
        );

        // Optionally save user locally
        _storage.write('currentUser', newUser.toJson());
        final savedUser = _storage.read('currentUser');
       print('Saved user in storage: $savedUser');

        // Show success message
        HkHelperFunctions.successSnackBar(
            title: 'Congratulations',
            message:
                'Your account has been created! Proceed to verify email.');

        // Navigate to Verify Email Screen
        Get.to(() => VerifyEmailScreen(email: email.text.trim()));
      } else {
        // Parse error message from API
        final error = jsonDecode(response.body);
        String errorMsg = "Registration failed";
        if (error is Map && error.containsKey('detail')) {
          errorMsg = error['detail'];
        } else if (error is Map && error.containsKey('email')) {
          errorMsg = error['email'][0];
        }
        HkHelperFunctions.errorSnackBar(title: 'Error', message: errorMsg);
      }
    } catch (e) {
      HkFullScreenLoader.stopLoading();
      HkHelperFunctions.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    }
  }
}
