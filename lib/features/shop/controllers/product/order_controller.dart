import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:shopping_store/common/widgets/success_screen/success_screen.dart';
import 'package:shopping_store/features/personalization/controllers/address_controller.dart';
import 'package:shopping_store/features/personalization/controllers/user_controller.dart';
import 'package:shopping_store/features/shop/controllers/product/cart_controller.dart';
import 'package:shopping_store/features/shop/controllers/product/checkout_controller.dart';
import 'package:shopping_store/utils/constants/enums.dart';
import 'package:shopping_store/utils/helpers/helper_functions.dart';
import 'package:shopping_store/utils/popups/full_screen_loader.dart';
import 'package:shopping_store/features/authentication/screens/login/login.dart';

import '../../../../data/repositories/order/order_repository.dart';
import '../../../../navigation_menu.dart';
import '../../../../utils/constants/image_strings.dart';
import '../../models/order_model.dart';

class OrderController extends GetxController {
  static OrderController get instance => Get.find();

  /// Controllers
  final cartController = CartController.instance;
  final addressController = AddressController.instance;
  final checkoutController = CheckoutController.instance;
  final userController = UserController.instance; // Use local user
  final orderRepository = Get.put(OrderRepository());

  /// Fetch user's order history
  Future<List<OrderModel>> fetchUserOrders() async {
    try {
      final userOrders = await orderRepository.fetchUserOrders();
      return userOrders;
    } catch (e) {
      print(e);
      HkHelperFunctions.warningSnackBar(
        title: 'Oh Snap!',
        message: e.toString(),
      );
      return [];
    }
  }

  /// Process a new order
  void processOrder(double totalAmount) async {
    try {
      // Start Loader
      HkFullScreenLoader.openLoadingDialog(
        'Processing your order...',
        HkImages.pencilAnimation,
      );

      // Get current user ID from UserController
     final userId = userController.currentUser.value.id;

if (userId.isEmpty) {
  // Stop the full screen loader
  HkFullScreenLoader.stopLoading();

  // Show warning snackbar
  HkHelperFunctions.warningSnackBar(
    title: 'User Not Found',
    message: 'User should first sign up.',
  );

  // Redirect to LoginScreen
  Future.microtask(() {
    Get.offAll(() => const LoginScreen());
  });

  return;
}


      // Create order
      final order = OrderModel(
        id: UniqueKey().toString(),
        userId: userId,
        status: OrderStatus.pending,
        totalAmount: totalAmount,
        orderDate: DateTime.now(),
        paymentMethod: checkoutController.selectedPaymentMethod.value.name,
        address: addressController.selectedAddress.value,
        deliveryDate: DateTime.now(),
        items: cartController.cartItems.toList(),
      );

      // Save order locally or via your API
      await orderRepository.saveOrder(order);

      // Clear cart
      cartController.clearCart();

      // Stop Loader
      HkFullScreenLoader.stopLoading();

      // Show Success Screen
      Get.off(() => SuccessScreen(
            image: HkImages.successfulPaymentIcon,
            title: 'Payment Success!',
            subtitle: 'Your item will be shipped soon!',
            onPress: () => Get.offAll(() => const NavigationMenu()),
          ));
    } catch (e) {
      HkFullScreenLoader.stopLoading();
      HkHelperFunctions.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    }
  }
}
