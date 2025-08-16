import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:encrypt/encrypt.dart';
import 'dart:convert';

class SecureStorageService {
  static const _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
    ),
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
    ),
    mOptions: MacOsOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
      synchronizable: false,
    ),
  );

  static final SecureStorageService instance = SecureStorageService._init();
  SecureStorageService._init();

  // Encryption key for additional security layer
  final _key = Key.fromBase64('UzI5aGRmODM5ZGY5MzQ1OWQ4NDM5ZDgzNDU5ZDg0Mw==');
  final _iv = IV.fromBase64('ZGY5MzQ1OWQ4NDM5ZDgz');
  late final Encrypter _encrypter;

  SecureStorageService() {
    _encrypter = Encrypter(AES(_key));
  }

  // Store API key securely
  Future<void> storeApiKey(String providerId, String apiKey) async {
    final encrypted = _encrypter.encrypt(apiKey, iv: _iv);
    await _storage.write(key: 'api_key_$providerId', value: encrypted.base64);
  }

  // Retrieve API key
  Future<String?> getApiKey(String providerId) async {
    final encryptedValue = await _storage.read(key: 'api_key_$providerId');
    if (encryptedValue == null) return null;
    
    final encrypted = Encrypted.fromBase64(encryptedValue);
    return _encrypter.decrypt(encrypted, iv: _iv);
  }

  // Delete API key
  Future<void> deleteApiKey(String providerId) async {
    await _storage.delete(key: 'api_key_$providerId');
  }

  // Store user credentials
  Future<void> storeCredentials(String username, String password) async {
    final credentials = {'username': username, 'password': password};
    final jsonString = jsonEncode(credentials);
    final encrypted = _encrypter.encrypt(jsonString, iv: _iv);
    await _storage.write(key: 'user_credentials', value: encrypted.base64);
  }

  // Get user credentials
  Future<Map<String, String>?> getCredentials() async {
    final encryptedValue = await _storage.read(key: 'user_credentials');
    if (encryptedValue == null) return null;
    
    final encrypted = Encrypted.fromBase64(encryptedValue);
    final jsonString = _encrypter.decrypt(encrypted, iv: _iv);
    return Map<String, String>.from(jsonDecode(jsonString));
  }

  // Store authentication token
  Future<void> storeAuthToken(String token) async {
    await _storage.write(key: 'auth_token', value: token);
  }

  // Get authentication token
  Future<String?> getAuthToken() async {
    return await _storage.read(key: 'auth_token');
  }

  // Clear authentication token
  Future<void> clearAuthToken() async {
    await _storage.delete(key: 'auth_token');
  }

  // Store user preferences
  Future<void> storePreferences(Map<String, dynamic> preferences) async {
    final jsonString = jsonEncode(preferences);
    await _storage.write(key: 'user_preferences', value: jsonString);
  }

  // Get user preferences
  Future<Map<String, dynamic>?> getPreferences() async {
    final jsonString = await _storage.read(key: 'user_preferences');
    if (jsonString == null) return null;
    return jsonDecode(jsonString);
  }

  // Clear all stored data
  Future<void> clearAll() async {
    await _storage.deleteAll();
  }

  // Check if user is authenticated
  Future<bool> isAuthenticated() async {
    final token = await getAuthToken();
    return token != null;
  }

  // Store license key
  Future<void> storeLicenseKey(String licenseKey) async {
    final encrypted = _encrypter.encrypt(licenseKey, iv: _iv);
    await _storage.write(key: 'license_key', value: encrypted.base64);
  }

  // Get license key
  Future<String?> getLicenseKey() async {
    final encryptedValue = await _storage.read(key: 'license_key');
    if (encryptedValue == null) return null;
    
    final encrypted = Encrypted.fromBase64(encryptedValue);
    return _encrypter.decrypt(encrypted, iv: _iv);
  }

  // Store last sync timestamp
  Future<void> setLastSyncTime(DateTime time) async {
    await _storage.write(key: 'last_sync', value: time.toIso8601String());
  }

  // Get last sync timestamp
  Future<DateTime?> getLastSyncTime() async {
    final timeString = await _storage.read(key: 'last_sync');
    if (timeString == null) return null;
    return DateTime.parse(timeString);
  }
}