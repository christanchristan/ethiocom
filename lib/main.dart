import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'package:shopping_store/features/personalization/controllers/user_controller.dart';
import 'data/repositories/authentication/authentication_repository.dart';
import 'package:shopping_store/features/shop/controllers/product/variation_controller.dart';
import 'my_app.dart';
import 'package:shopping_store/utils/local_storage/storage_utility.dart';
import 'package:shopping_store/navigation_menu.dart';
import 'package:shopping_store/features/shop/controllers/product/cart_controller.dart';
void main() async { 
  WidgetsFlutterBinding.ensureInitialized();

  FlutterNativeSplash.preserve(
      widgetsBinding: WidgetsFlutterBinding.ensureInitialized());

  await HkLocalStorage.init("Gullit Market");
  
  Get.put(AuthenticationRepository(), permanent: true);
  Get.put(UserController(), permanent: true);
  Get.put(VariationController(), permanent: true);
    Get.put(CartController(), permanent: true);
  Get.put(NavigationController(), permanent: true);

  runApp(const MyApp());
}
