import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shopping_store/bindings/general_bindings.dart';
import 'package:shopping_store/routes/app_routes.dart';
import 'package:shopping_store/utils/theme/theme.dart';

import 'navigation_menu.dart'; // IMPORTANT

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,

      themeMode: ThemeMode.system,
      theme: HkAppTheme.lightTheme,
      darkTheme: HkAppTheme.darkTheme,

      initialBinding: GeneralBindings(),
      getPages: AppRoutes.pages,

      /// ⭐ FIXED: Start with NavigationMenu, so bottom nav appears
      home: const NavigationMenu(),
    );
  }
}
