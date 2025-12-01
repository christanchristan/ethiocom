import 'package:flutter/foundation.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:shopping_store/features/authentication/screens/login/login.dart';
import 'package:shopping_store/features/authentication/screens/onboarding/onboarding.dart';
import 'package:shopping_store/features/authentication/screens/signup/verify_email.dart';
import 'package:shopping_store/features/shop/screens/home/home%20copy.dart';
import 'package:shopping_store/navigation_menu.dart';
import 'package:shopping_store/utils/local_storage/storage_utility.dart';

class AuthenticationRepository extends GetxController {
  static AuthenticationRepository get instance => Get.find();

  /// Late initialization for GetStorage
  late final GetStorage deviceStorage;

  /// Reactive variable for current user email
  RxString? _currentUserEmail;
  String? get currentUserEmail => _currentUserEmail?.value;

  /// Called from main.dart on app launch
  @override
  void onInit() {
    super.onInit();
    deviceStorage = GetStorage(); // ✅ Safe initialization
  }

  @override
  void onReady() {
    FlutterNativeSplash.remove(); // Remove splash screen
    screenRedirect();
  }

  /// Redirect to appropriate screen based on login and verification
  Future<void> screenRedirect() async {
    final email = deviceStorage.read('current_user_email');
    final verified = deviceStorage.read('email_verified') ?? false;

    if (email != null) {
      _currentUserEmail = email.obs;

      if (verified) {
        await HkLocalStorage.init(email);
        Get.offAll(() => const NavigationMenu());
      } else {
        Get.offAll(() => VerifyEmailScreen(email: email));
      }
    } else {
      deviceStorage.writeIfNull('IsFirstTime', true);
      deviceStorage.read('IsFirstTime') != true
          ? Get.offAll(() => const NavigationMenu())
          : Get.offAll(() => const OnBoardingScreen());
    }
  }

  /*---------- Email & Password Authentication ----------*/

  /// Register a new user
  Future<void> registerWithEmailAndPassword(String email, String password) async {
    final users = deviceStorage.read('users') ?? {};
    if (users.containsKey(email)) {
      throw 'Email already registered';
    }
    users[email] = {
      'password': password,
      'email_verified': false,
    };
    deviceStorage.write('users', users);
    deviceStorage.write('current_user_email', email);
    _currentUserEmail = email.obs;
  }

  /// Login existing user
  Future<void> loginWithEmailAndPassword(String email, String password) async {
    final users = deviceStorage.read('users') ?? {};
    if (!users.containsKey(email) || users[email]['password'] != password) {
      throw 'Invalid email or password';
    }

    deviceStorage.write('current_user_email', email);
    _currentUserEmail = email.obs; 
    final savedEmail = deviceStorage.read('current_user_email');
   print('Saved email in local storage: $savedEmail'); // Should print: nathanael@example.com
  }

  /// Mark email as verified
  Future<void> sendEmailVerification() async {
    final email = currentUserEmail;
    if (email == null) throw 'No email is varified';

    final users = deviceStorage.read('users') ?? {};
    if (users.containsKey(email)) {
      users[email]['email_verified'] = true;
      deviceStorage.write('users', users);
      deviceStorage.write('email_verified', true);
    }
  }

  /// Reset password
  Future<void> sendPasswordResetEmail(String email, String newPassword) async {
    final users = deviceStorage.read('users') ?? {};
    if (!users.containsKey(email)) throw 'Email not registered';

    users[email]['password'] = newPassword;
    deviceStorage.write('users', users);
  }

  /// Logout user
  Future<void> logout() async {
    deviceStorage.remove('current_user_email');
    deviceStorage.remove('email_verified');
    _currentUserEmail = null;
    Get.offAll(() => const LoginScreen());
  }

  /// Delete user account
  Future<void> deleteUserAccount() async {
    final email = currentUserEmail;
    if (email == null) return;

    final users = deviceStorage.read('users') ?? {};
    users.remove(email);
    deviceStorage.write('users', users);

    logout();
  }

  /*---------- Additional Helper Methods ----------*/

  /// Re-authenticate user using email & password
  Future<bool> reAuthenticateUser(String email, String password) async {
    final users = deviceStorage.read('users') ?? {};
    if (!users.containsKey(email) || users[email]['password'] != password) {
      return false; // Authentication failed
    }
    _currentUserEmail = email.obs;
    return true;
  }

  /// Getter for reactive email (can be used in Rx)
  RxString? get authUser => _currentUserEmail;
}
