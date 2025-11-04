import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureKeyStorage {
  static final _storage = FlutterSecureStorage();

  static const String _keyToken = "auth_token";
  static const String _keyMPIN = "user_mpin";
  static const String _keyBiometricEnabled = "biometric_enabled";

  // Token
  static Future<void> saveToken(String token) async {
    await _storage.write(key: _keyToken, value: token);
  }

  static Future<String?> getToken() async {
    return await _storage.read(key: _keyToken);
  }

  static Future<void> deleteToken() async {
    await _storage.delete(key: _keyToken);
  }

  // MPIN
  static Future<void> saveMPIN(String mpin) async {
    await _storage.write(key: _keyMPIN, value: mpin);
  }

  static Future<String?> getMPIN() async {
    return await _storage.read(key: _keyMPIN);
  }

  static Future<void> deleteMPIN() async {
    await _storage.delete(key: _keyMPIN);
  }

  // Biometric toggle
  static Future<void> setBiometricEnabled(bool enabled) async {
    await _storage.write(key: _keyBiometricEnabled, value: enabled.toString());
  }

  static Future<bool> isBiometricEnabled() async {
    final value = await _storage.read(key: _keyBiometricEnabled);
    return value == 'true';
  }

  // Clear all secure data
  static Future<void> clearAll() async {
    await _storage.deleteAll();
  }
}
