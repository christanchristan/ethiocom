import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shopping_store/common/widgets/custom_shapes/containers/primary_header_container.dart';
import 'package:shopping_store/common/widgets/texts/section_heading.dart';
import 'package:shopping_store/common/widgets/products/product_cards/product_card_vertical.dart';
import 'package:shopping_store/common/widgets/shimmer/vertical_product_shimmer.dart';
import 'package:shopping_store/common/widgets/layouts/grid_layout.dart';
import 'package:shopping_store/features/shop/controllers/product/product_controller.dart';
import 'package:shopping_store/features/shop/screens/home/widgets/home_appbar.dart';
import 'package:shopping_store/features/shop/screens/home/widgets/home_categories.dart';
import 'package:shopping_store/utils/constants/colors.dart';
import 'package:shopping_store/utils/constants/sizes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProductController());
    final TextEditingController searchController = TextEditingController();

    return Scaffold(
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value) {
            return const HkVerticalProductShimmer(itemCount: 6);
          }

          final List<Widget> homeContent = [
            PrimaryHeaderSection(searchController: searchController),
            const SizedBox(height: HkSizes.spaceBtwSections),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: HkSizes.defaultSpace),
              child: HkSectionHeading(
                title: 'Popular Products',
                showActionButton: true,
              ),
            ),
            const SizedBox(height: HkSizes.spaceBtwItems),
          ];

          if (controller.featuredProducts.isEmpty) {
            homeContent.add(
              Center(
                child: Text(
                  'No Data Found!',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            );
          } else {
            homeContent.add(
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: HkSizes.defaultSpace),
                child: HkGridLayout(
                  itemCount: controller.featuredProducts.length,
                  itemBuilder: (context, index) {
                    return HkProductCardVertical(
                      product: controller.featuredProducts[index],
                    );
                  },
                ),
              ),
            );
          }

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: homeContent,
            ),
          );
        }),
      ),
    );
  }
}

// --- Primary Header Section with Search ---
class PrimaryHeaderSection extends StatelessWidget {
  final TextEditingController searchController;
  const PrimaryHeaderSection({super.key, required this.searchController});

  @override
  Widget build(BuildContext context) {
    return HkPrimaryHeaderContainer(
      child: Column(
        children: [
          HkHomeAppBar(),
          const SizedBox(height: HkSizes.spaceBtwSections),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: HkSizes.defaultSpace),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: searchController,
                    decoration: InputDecoration(
                      hintText: 'Search in Store',
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.white70,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {
                    final query = searchController.text.trim();
                    if (query.isNotEmpty) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => SearchResultPage(query: query),
                        ),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    backgroundColor: Colors.orange,
                  ),
                  child: const Icon(Icons.arrow_forward),
                ),
              ],
            ),
          ),
          const SizedBox(height: HkSizes.spaceBtwSections),
          Padding(
            padding: const EdgeInsets.only(left: HkSizes.defaultSpace),
            child: Column(
              children: [
                const HkSectionHeading(
                  title: 'Popular Categories',
                  textColor: HkColors.white,
                ),
                const SizedBox(height: HkSizes.spaceBtwItems),
                HkHomeCategories(),
              ],
            ),
          ),
          const SizedBox(height: HkSizes.spaceBtwItems * 1.5),
        ],
      ),
    );
  }
}



// --- Search Result Page ---
// --- Search Result Page ---
class SearchResultPage extends StatefulWidget {
  final String query;
  const SearchResultPage({super.key, required this.query});

  @override
  State<SearchResultPage> createState() => _SearchResultPageState();
}

class _SearchResultPageState extends State<SearchResultPage> {
  List<dynamic> results = [];
  bool isLoading = false;
  String error = '';

  Future<void> fetchSearchResults() async {
    setState(() {
      isLoading = true;
      error = '';
    });

    try {
      final response = await http.get(
        Uri.parse(
            'http://192.168.0.101:8000/api/core/search/?q=${Uri.encodeQueryComponent(widget.query)}'),
        headers: { 
          'accept': 'application/json',
          // Add auth headers or CSRF token if required
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data is Map && data.containsKey('products')) {
          results = data['products'];
        } else if (data is List) {
          results = data;
        } else {
          results = [];
        }
      } else {
        error = 'Server returned ${response.statusCode}';
      }
    } catch (e) {
      error = e.toString();
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    fetchSearchResults();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Search: ${widget.query}'),
        backgroundColor: Colors.orange,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : error.isNotEmpty
              ? Center(child: Text(error))
              : results.isEmpty
                  ? const Center(child: Text('No results found'))
                  : Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: HkSizes.defaultSpace, vertical: 12),
                      child: HkGridLayout(
                        itemCount: results.length,
                        itemBuilder: (context, index) {
                          final product = results[index];
                          // Ensure your HkProductCardVertical can handle a Map
                          // If not, you might need to create a Product model from map
                          return HkProductCardVertical(
                            product: product,
                          );
                        },
                      ),
                    ),
    );
  }
}









