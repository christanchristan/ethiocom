import 'package:get_storage/get_storage.dart';

class HkLocalStorage {
  /// Late-initialized GetStorage instance
  late final GetStorage _storage;

  /// Singleton instance
  static HkLocalStorage? _instance;

  /// Private constructor
  HkLocalStorage._internal();

  /// Factory constructor for singleton
  factory HkLocalStorage.instance() {
    _instance ??= HkLocalStorage._internal();
    return _instance!;
  }

  /// Initialize GetStorage with a bucket name
  static Future<void> init(String bucketName) async {
    await GetStorage.init(bucketName);
    _instance ??= HkLocalStorage._internal();
    _instance!._storage = GetStorage(bucketName);
  }

  /// ---------------- Generic Methods ----------------

  /// Save any type of data
  Future<void> saveData<T>(String key, T value) async {
    await _storage.write(key, value);
  }

  /// Read any type of data
  T? readData<T>(String key) {
    return _storage.read<T>(key);
  }

  /// Remove data by key
  Future<void> removeData(String key) async {
    await _storage.remove(key);
  }

  /// Clear all stored data
  Future<void> clearAll() async {
    await _storage.erase();
  }
}

