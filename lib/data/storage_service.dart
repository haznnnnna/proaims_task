import 'package:get_storage/get_storage.dart';

class LocalStorage {
  static final GetStorage _storage = GetStorage();

  static Future<void> init() async {
    await GetStorage.init();
  }

  static void write({required String key, required dynamic value}) {
    _storage.write(key, value);
  }

  static dynamic read(String key) {
    return _storage.read(key);
  }

  static void remove(String key) {
    _storage.remove(key);
  }

  static void clear() {
    _storage.erase();
  }
}