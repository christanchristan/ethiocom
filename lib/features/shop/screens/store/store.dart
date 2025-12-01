import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shopping_store/common/widgets/appbar/appbar.dart';
import 'package:shopping_store/common/widgets/layouts/grid_layout.dart';
import 'package:shopping_store/common/widgets/shimmer/brands_shimmer.dart';
import 'package:shopping_store/common/widgets/texts/section_heading.dart';
import 'package:shopping_store/features/shop/controllers/category_controller.dart';
import 'package:shopping_store/utils/constants/colors.dart';
import 'package:shopping_store/utils/constants/sizes.dart';

class StoreScreen extends StatefulWidget {
  const StoreScreen({super.key});

  @override
  State<StoreScreen> createState() => _StoreScreenState();
}

class _StoreScreenState extends State<StoreScreen> {
  final categories = CategoryController.instance.featuredCategories;
  int selectedIndex = 0;

  final categoryController = Get.put(CategoryController());

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;

    // 12 subcategories for each main category
    final Map<String, List<Map<String, dynamic>>> subCategories = {
      'Electronics': [
        {'name': 'Phones', 'icon': Icons.phone_android},
        {'name': 'Laptops', 'icon': Icons.laptop_mac},
        {'name': 'Computers', 'icon': Icons.desktop_mac},
        {'name': 'Smart Watches', 'icon': Icons.watch},
        {'name': 'Cameras', 'icon': Icons.camera_alt},
        {'name': 'Headphones', 'icon': Icons.headphones},
        {'name': 'Gaming', 'icon': Icons.videogame_asset},
        {'name': 'TV & Audio', 'icon': Icons.tv},
        {'name': 'Projectors', 'icon': Icons.slideshow},
        {'name': 'Printers', 'icon': Icons.print},
        {'name': 'Routers', 'icon': Icons.router},
        {'name': 'Storage', 'icon': Icons.sd_storage},
      ],
      'Apparel': [
        {'name': 'Shirts', 'icon': Icons.checkroom},
        {'name': 'Shoes', 'icon': Icons.sports_handball},
        {'name': 'Bags', 'icon': Icons.work_outline},
        {'name': 'Jackets', 'icon': Icons.ac_unit},
        {'name': 'Hats', 'icon': Icons.hiking},
        {'name': 'Socks', 'icon': Icons.checkroom},
        {'name': 'Pants', 'icon': Icons.accessibility},
        
        {'name': 'Belts', 'icon': Icons.link},
        {'name': 'Gloves', 'icon': Icons.handshake},
        {'name': 'Scarves', 'icon': Icons.tag_faces},
        {'name': 'Underwear', 'icon': Icons.shopping_bag},
      ],
      'Beauty': [
        {'name': 'Makeup', 'icon': Icons.brush},
        {'name': 'Skincare', 'icon': Icons.spa},
        {'name': 'Perfume', 'icon': Icons.local_florist},
        {'name': 'Haircare', 'icon': Icons.content_cut},
        {'name': 'Nails', 'icon': Icons.ac_unit},
        {'name': 'Bath & Body', 'icon': Icons.bathroom},
        {'name': 'Oral Care', 'icon': Icons.masks},
        {'name': 'Fragrance', 'icon': Icons.local_florist},
        {'name': 'Tools', 'icon': Icons.build},
        {'name': 'Gifts', 'icon': Icons.card_giftcard},
        {'name': 'Accessories', 'icon': Icons.watch},
        {'name': 'Masks', 'icon': Icons.masks},
      ],
      'Food': [
        {'name': 'Fruits', 'icon': Icons.local_grocery_store},
        {'name': 'Vegetables', 'icon': Icons.grass},
        {'name': 'Snacks', 'icon': Icons.fastfood},
        {'name': 'Beverages', 'icon': Icons.local_drink},
        {'name': 'Meat', 'icon': Icons.set_meal},
        {'name': 'Seafood', 'icon': Icons.restaurant_menu},
        {'name': 'Dairy', 'icon': Icons.icecream},
        {'name': 'Bakery', 'icon': Icons.cake},
        {'name': 'Canned Goods', 'icon': Icons.archive},
        {'name': 'Condiments', 'icon': Icons.local_dining},
        {'name': 'Frozen', 'icon': Icons.ac_unit},
        {'name': 'Organic', 'icon': Icons.eco},
      ],
      'Phones': [
        {'name': 'Android', 'icon': Icons.android},
        {'name': 'iOS', 'icon': Icons.phone_iphone},
        {'name': 'Accessories', 'icon': Icons.headphones},
        {'name': 'Chargers', 'icon': Icons.battery_charging_full},
        {'name': 'Cases', 'icon': Icons.dock},
        {'name': 'Screen Protectors', 'icon': Icons.phone_android},
        {'name': 'Wearables', 'icon': Icons.watch},
        {'name': 'SIM Cards', 'icon': Icons.sim_card},
        {'name': 'Cables', 'icon': Icons.cable},
        {'name': 'Power Banks', 'icon': Icons.battery_full},
        {'name': 'Earphones', 'icon': Icons.headphones},
        {'name': 'Speakers', 'icon': Icons.speaker},
      ],
      'Medicine': [
        {'name': 'Pain Relief', 'icon': Icons.medical_services},
        {'name': 'Supplements', 'icon': Icons.health_and_safety},
        {'name': 'First Aid', 'icon': Icons.healing},
        {'name': 'Vitamins', 'icon': Icons.local_hospital},
        {'name': 'Prescription', 'icon': Icons.local_pharmacy},
        {'name': 'Herbal', 'icon': Icons.eco},
        {'name': 'Personal Care', 'icon': Icons.shield},
        {'name': 'Baby Care', 'icon': Icons.baby_changing_station},
        {'name': 'Masks', 'icon': Icons.masks},
        {'name': 'Disinfectants', 'icon': Icons.cleaning_services},
        {'name': 'Thermometers', 'icon': Icons.thermostat},
        {'name': 'Devices', 'icon': Icons.devices},
      ],
    };

    final currentCategoryName = categories[selectedIndex].title;
    final currentSubCategories = subCategories[currentCategoryName] ?? [];

    return Scaffold(
      appBar: HkAppBar(
        title: Text('Store', style: Theme.of(context).textTheme.headlineMedium),
      ),
      body: Row(
        children: [
          // LEFT CATEGORY LIST
          Container(
            width: 140,
            color: dark ? Colors.grey.shade900 : Colors.grey.shade100,
            child: ListView.builder(
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final isSelected = index == selectedIndex;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedIndex = index;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    color: isSelected ? Colors.blue.shade100 : Colors.transparent,
                    child: Text(
                      categories[index].title,
                      style: TextStyle(
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        color: isSelected ? Colors.blueAccent : Colors.black,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // RIGHT SIDE: Subcategories + Brands
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Subcategories
                  if (currentSubCategories.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: HkSizes.defaultSpace, vertical: HkSizes.defaultSpace),
                      child: HkGridLayout(
                        itemCount: currentSubCategories.length,
                        mainAxisExtent: 120,
                        itemBuilder: (context, index) {
                          final sub = currentSubCategories[index];
                          return Column(
                            children: [
                              CircleAvatar(
                                radius: 35,
                                backgroundColor: HkColors.primary.withOpacity(0.1),
                                child: Icon(
                                  sub['icon'],
                                  size: 30,
                                  color: HkColors.primary,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                sub['name'],
                                textAlign: TextAlign.center,
                                style: const TextStyle(fontSize: 12),
                              ),
                            ],
                          );
                        },
                      ),
                    ),

                  const SizedBox(height: HkSizes.spaceBtwSections),

                  // Featured Brands (Optional)
                  Padding(
                    padding: const EdgeInsets.all(HkSizes.defaultSpace),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        HkSectionHeading(title: 'Featured Brands'),
                        const SizedBox(height: HkSizes.spaceBtwItems / 1.5),
                        Obx(() {
                          if (categoryController.isLoading.value) {
                            return const HkBrandsShimmer();
                          }
                          if (categoryController.allCategories.isEmpty) {
                            return Center(
                              child: Text(
                                'No Brands Found!',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium!
                                    .apply(color: Colors.white),
                              ),
                            );
                          }
                          return HkGridLayout(
                            itemCount: categoryController.allCategories.length,
                            mainAxisExtent: 80,
                            itemBuilder: (context, index) {
                              final brand = categoryController.allCategories[index];
                              return Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  border: Border.all(color: HkColors.primary.withOpacity(0.2)),
                                  borderRadius: BorderRadius.circular(10),
                                  color: Colors.white,
                                ),
                                child: Center(
                                  child: Text(
                                    brand.title ?? 'Brand',
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ),
                              );
                            },
                          );
                        }),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
