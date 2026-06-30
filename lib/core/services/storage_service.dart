import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class StorageService {
  static const FlutterSecureStorage _storage = FlutterSecureStorage();
  static const String _keyPhone = 'user_phone';

  static Future<void> savePhone(String phone) async {
    await _storage.write(key: _keyPhone, value: phone);
  }

  static Future<String?> getPhone() async {
    return await _storage.read(key: _keyPhone);
  }

  static Future<void> clearPhone() async {
    await _storage.delete(key: _keyPhone);
  }
}