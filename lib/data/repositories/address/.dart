// address_repository.dart
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:shopping_store/data/repositories/authentication/authentication_repository.dart';
import '../../../features/authentication/models/address_model.dart';

class AddressRepository extends GetxController {
  static AddressRepository get instance => Get.find();

  /// Late initialization for GetStorage to avoid LateInitializationError
  late final GetStorage _storage;

  @override
  void onInit() {
    super.onInit();
    _storage = GetStorage(); // Safe initialization after GetStorage.init()
  }

  /// Fetch user addresses
  Future<List<AddressModel>> fetchUserAddresses() async {
    try {
      final email = AuthenticationRepository.instance.currentUserEmail;
      if (email == null) throw 'User not logged in8';

      final allAddresses = _storage.read('addresses_$email') ?? [];
      return List<AddressModel>.from(
        allAddresses.map((e) => AddressModel.fromJson(Map<String, dynamic>.from(e))),
      );
    } catch (e) {
      print(e);
      throw 'Unable to fetch addresses. Try again later';
    }
  }

  /// Update "selected" field for a specific address
  Future<void> updateSelectedField(String addressId, bool selected) async {
    try {
      final email = AuthenticationRepository.instance.currentUserEmail;
      if (email == null) throw 'User not logged in7';

      final allAddresses = _storage.read('addresses_$email') ?? [];
      final updatedAddresses = allAddresses.map((address) {
        final map = Map<String, dynamic>.from(address);
        if (map['id'] == addressId) {
          map['selected'] = selected;
        } else if (selected) {
          // Ensure only one address is selected at a time
          map['selected'] = false;
        }
        return map;
      }).toList();

      _storage.write('addresses_$email', updatedAddresses);
    } catch (e) {
      throw 'Unable to update your address selection. Try again later';
    }
  }

  /// Add a new address
  Future<String> addAddress(AddressModel address) async {
    try {
      final email = AuthenticationRepository.instance.currentUserEmail;
      if (email == null) throw 'User not logged in6';

      final allAddresses = _storage.read('addresses_$email') ?? [];

      // Generate a unique ID for the new address
      final newAddress = address.toJson();
      newAddress['id'] = DateTime.now().millisecondsSinceEpoch.toString();

      allAddresses.add(newAddress);
      _storage.write('addresses_$email', allAddresses);

      return newAddress['id'];
    } catch (e) {
      throw 'Something went wrong while saving address information. Try again later';
    }
  }
}
