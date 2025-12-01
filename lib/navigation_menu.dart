import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:shopping_store/features/authentication/screens/login/login.dart';
import 'package:shopping_store/utils/constants/colors.dart';
import 'package:shopping_store/utils/helpers/helper_functions.dart';

// Your existing pages
import 'features/shop/screens/home/home.dart';
import 'features/shop/screens/store/store.dart';
import 'features/shop/screens/wishlist/wishlist.dart';
import 'features/personalization/screens/settings/settings.dart';
import 'package:shopping_store/features/shop/screens/checkout/checkout.dart';
/// ---------------------- Navigation Menu ---------------------- ///
class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  @override
  Widget build(BuildContext context) {
    // Get existing navigation controller
    final controller = Get.find<NavigationController>();
    final dark = HkHelperFunctions.isDarkMode(context);

    return Obx(() {
      return Scaffold(
        // --------------------- AppBar --------------------- //
        appBar: AppBar(
          title: const Text("Gullit Market"),
          actions: [
            IconButton(
              icon: const Icon(Icons.search),
              onPressed: () {
                showSearch(context: context, delegate: _SimpleSearchDelegate());
              },
            )
          ],
        ),

        // --------------------- Body --------------------- //
        body: controller.screens[controller.selectedIndex.value],

        // --------------------- Bottom Navigation --------------------- //
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: controller.selectedIndex.value,
          onTap: (index) => controller.selectedIndex.value = index,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.orange,
          unselectedItemColor: Colors.grey[600],
          backgroundColor: dark ? HkColors.dark : HkColors.light,

          items: const [
            BottomNavigationBarItem(
              icon: Icon(Iconsax.home),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Iconsax.shop),
              label: "Catagories",
            ),
            BottomNavigationBarItem(
              icon: Icon(Iconsax.heart),
              label: "Cart",
            ),
              BottomNavigationBarItem(
              icon: Icon(Iconsax.user),
              label: "Login",
            ),
            BottomNavigationBarItem(
              icon: Icon(Iconsax.user),
              label: "Profile",
            ),
          ],
        ),
      );
    });
  }
}

/// ---------------------- Search Delegate ---------------------- ///
class _SimpleSearchDelegate extends SearchDelegate<String?> {
  final List<String> _suggestions = [
    'phone',
    'laptop',
    'shoes',
    'furniture',
    'toys',
    'beauty',
  ];

  @override
  List<Widget>? buildActions(BuildContext context) => [
        IconButton(
          onPressed: () => query = '',
          icon: const Icon(Icons.clear),
        ),
      ];

  @override
  Widget? buildLeading(BuildContext context) => IconButton(
        onPressed: () => close(context, null),
        icon: const Icon(Icons.arrow_back),
      );

  @override
  Widget buildResults(BuildContext context) {
    return Center(
      child: Text('Search results for "$query" (demo)'),
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final suggestions = query.isEmpty
        ? _suggestions
        : _suggestions
            .where(
              (s) => s.toLowerCase().contains(query.toLowerCase()),
            )
            .toList();

    return ListView.builder(
      itemCount: suggestions.length,
      itemBuilder: (context, i) => ListTile(
        title: Text(suggestions[i]),
        onTap: () => query = suggestions[i],
      ),
    );
  }
}

/// ---------------------- Navigation Controller ---------------------- ///
class NavigationController extends GetxController {
  final RxInt selectedIndex = 0.obs;

  final screens = [
    const HomeScreen(),
    const StoreScreen(),
    const CheckoutScreen(),
   
    const LoginScreen(),
    const SettingsScreen(),
  ];
}
