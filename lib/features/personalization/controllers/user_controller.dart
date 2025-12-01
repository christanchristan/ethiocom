import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:get_storage/get_storage.dart';
import 'package:shopping_store/features/authentication/models/user_model.dart';
import 'package:shopping_store/features/authentication/screens/login/login.dart';
import 'package:shopping_store/utils/constants/image_strings.dart';
import 'package:shopping_store/utils/helpers/helper_functions.dart';
import 'package:shopping_store/utils/helpers/network_manager.dart';
import 'package:shopping_store/utils/popups/full_screen_loader.dart';

class UserController extends GetxController {
  static UserController get instance => Get.find();

  /// Loading & reactive variables
  final profileLoading = false.obs;
  final imageUploading = false.obs;
  final hidePassword = false.obs;

  /// Reactive current user
  Rx<UserModel> currentUser = UserModel.empty().obs;

  /// Late initialization for GetStorage
  late final GetStorage localStorage;

  /// Text controllers for re-authentication forms
  final TextEditingController verifyEmail = TextEditingController();
  final TextEditingController verifyPassword = TextEditingController();
  GlobalKey<FormState> reAuthFormKey = GlobalKey<FormState>();

  @override
  void onInit() {
    super.onInit();

    // Initialize GetStorage safely after main() init
    localStorage = GetStorage();

    // Load user from storage
    loadUserFromStorage();
  }

  /// ---------------- AUTO-LOGIN ----------------
  void loadUserFromStorage() {
    final users = localStorage.read('users') ?? [];
    if (users.isNotEmpty) {
      final userData = users[0];
      currentUser.value = UserModel(
        id: userData['Id'] ?? '',
        firstName: userData['FirstName'] ?? '',
        lastName: userData['LastName'] ?? '',
        username: userData['Username'] ?? '',
        email: userData['Email'] ?? '',
        phoneNumber: userData['PhoneNumber'] ?? '',
        profilePicture: userData['ProfilePicture'] ?? '',
        password: userData['Password'] ?? '',
      );
    } else {
      currentUser.value = UserModel.empty();
    }
  }

  bool get isLoggedIn => currentUser.value.email.isNotEmpty;

  /// Save user record locally
  Future<void> saveUserRecord(UserModel user) async {
    try {
      currentUser.value = user;

      final users = localStorage.read('users') ?? [];
      users.removeWhere((u) => u['Id'] == user.id);
      users.add(user.toJson());
      localStorage.write('users', users);
    } catch (e) {
      HkHelperFunctions.warningSnackBar(
        title: 'Data not saved',
        message:
            'Something went wrong while saving your information. You can re-save your data in your profile.',
      );
    }
  }

  /// Delete user account locally (logout)
  Future<void> deleteUserAccount() async {
    try {
      HkFullScreenLoader.openLoadingDialog('Processing', HkImages.docerAnimation);

      final users = localStorage.read('users') ?? [];
      users.removeWhere((u) => u['Id'] == currentUser.value.id);
      localStorage.write('users', users);

      currentUser.value = UserModel.empty();

      HkFullScreenLoader.stopLoading();
      Get.offAll(() => const LoginScreen());
    } catch (e) {
      HkFullScreenLoader.stopLoading();
      HkHelperFunctions.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    }
  }

  /// Upload user profile picture locally
  Future<void> uploadUserProfilePicture() async {
    try {
      final image = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        imageQuality: 70,
        maxWidth: 512,
        maxHeight: 512,
      );
      if (image != null) {
        imageUploading.value = true;
        final imagePath = image.path;

        currentUser.update((user) {
          if (user != null) user.profilePicture = imagePath;
        });
        currentUser.refresh();

        final users = localStorage.read('users') ?? [];
        final index = users.indexWhere((u) => u['Id'] == currentUser.value.id);
        if (index != -1) {
          users[index]['ProfilePicture'] = imagePath;
          localStorage.write('users', users);
        }

        HkHelperFunctions.successSnackBar(
          title: 'Congratulations',
          message: 'Your Profile Image has been updated!',
        );
      }
    } catch (e) {
      HkHelperFunctions.errorSnackBar(title: 'Oh Snap!', message: 'Something went wrong: $e');
    } finally {
      imageUploading.value = false;
    }
  }

  /// Re-authenticate user using email & password locally
  Future<void> reAuthenticateEmailAndPasswordUser() async {
    try {
      if (!reAuthFormKey.currentState!.validate()) return;

      final emailInput = verifyEmail.text.trim();
      final passwordInput = verifyPassword.text.trim();

      final users = localStorage.read('users') ?? [];

      final matchedUser = users.firstWhere(
        (u) =>
            u['Email'] == emailInput &&
            u['Id'] == currentUser.value.id &&
            u['Password'] == passwordInput,
        orElse: () => null,
      );

      if (matchedUser != null) {
        HkHelperFunctions.successSnackBar(
            title: 'Success', message: 'User re-authenticated successfully!');
        Get.back();
      } else {
        HkHelperFunctions.errorSnackBar(
            title: 'Failed', message: 'Email or password is incorrect.');
      }
    } catch (e) {
      HkHelperFunctions.errorSnackBar(title: 'Error', message: 'Something went wrong: $e');
    }
  }

  /// Update user first & last name locally
  Future<void> updateUserName(String firstName, String lastName) async {
    try {
      currentUser.update((user) {
        if (user != null) {
          user.firstName = firstName;
          user.lastName = lastName;
        }
      });
      currentUser.refresh();

      final users = localStorage.read('users') ?? [];
      final index = users.indexWhere((u) => u['Id'] == currentUser.value.id);
      if (index != -1) {
        users[index]['FirstName'] = firstName;
        users[index]['LastName'] = lastName;
        localStorage.write('users', users);
      }

      HkHelperFunctions.successSnackBar(
          title: 'Congratulations', message: 'Your name has been updated!');
    } catch (e) {
      HkHelperFunctions.errorSnackBar(title: 'Error', message: e.toString());
    }
  }

  /// Helper: Full name getter
  String get fullName => '${currentUser.value.firstName} ${currentUser.value.lastName}';
}
