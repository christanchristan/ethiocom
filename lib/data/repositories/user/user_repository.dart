import 'dart:io';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:image_picker/image_picker.dart';
import '../../../features/authentication/models/user_model.dart';

class UserRepository extends GetxController {
  static UserRepository get instance => Get.find();

  /// Late initialization for GetStorage
  late final GetStorage _storage;

  @override
  void onInit() {
    super.onInit();
    _storage = GetStorage(); // ✅ Safe initialization
  }

  /// Save user locally
  Future<void> saveUserRecord(UserModel user) async {
    try {
      _storage.write('user_${user.id}', user.toJson());
    } catch (e) {
      throw 'Something went wrong. Please try again';
    }
  }

  /// Fetch user details
  Future<UserModel> fetchUserDetails(String userId) async {
    try {
      final data = _storage.read('user_$userId');
      if (data != null) {
        return UserModel.fromJson(Map<String, dynamic>.from(data));
      } else {
        return UserModel.empty();
      }
    } catch (e) {
      throw 'Something went wrong. Please try again';
    }
  }

  /// Update entire user data
  Future<void> updateUserDetails(UserModel updatedUser) async {
    try {
      _storage.write('user_${updatedUser.id}', updatedUser.toJson());
    } catch (e) {
      throw 'Something went wrong. Please try again';
    }
  }

  /// Update specific fields
  Future<void> updateSingleField(String userId, Map<String, dynamic> fields) async {
    try {
      final currentData = _storage.read('user_$userId') ?? {};
      final updatedData = {...Map<String, dynamic>.from(currentData), ...fields};
      _storage.write('user_$userId', updatedData);
    } catch (e) {
      throw 'Something went wrong. Please try again';
    }
  }

  /// Remove user
  Future<void> removeUserRecord(String userId) async {
    try {
      _storage.remove('user_$userId');
    } catch (e) {
      throw 'Something went wrong. Please try again';
    }
  }

  /// Upload image locally (simulate uploading)
  Future<String> uploadImage(String path, XFile image) async {
    try {
      final localPath = '$path/${image.name}';
      final file = File(image.path);
      await file.copy(localPath);
      return localPath; // return local path instead of Firebase URL
    } catch (e) {
      throw 'Something went wrong while uploading the image. Please try again';
    }
  }
}
