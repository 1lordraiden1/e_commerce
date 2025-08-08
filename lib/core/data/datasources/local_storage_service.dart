import 'dart:convert';

import 'package:e_commerce/core/constants/app_constants.dart';
import 'package:e_commerce/core/errors/exceptions.dart';
import 'package:e_commerce/core/utils/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A service for handling local storage operations using SharedPreferences.
/// 
/// This service provides methods for storing, retrieving, and removing data from local storage.
class LocalStorageService {
  static final LocalStorageService _instance = LocalStorageService._internal();
  late SharedPreferences _prefs;
  final LoggerService _logger = LoggerService();
  bool _initialized = false;

  factory LocalStorageService() {
    return _instance;
  }

  LocalStorageService._internal();

  /// Initializes the local storage service.
  /// 
  /// This method must be called before using any other methods of this service.
  Future<void> init() async {
    if (!_initialized) {
      _prefs = await SharedPreferences.getInstance();
      _initialized = true;
      _logger.debug('LocalStorageService initialized');
    }
  }

  /// Checks if the service is initialized and throws an exception if it's not.
  void _checkInitialized() {
    if (!_initialized) {
      throw CacheException('LocalStorageService not initialized. Call init() first.');
    }
  }

  /// Saves a string value to local storage.
  Future<bool> setString(String key, String value) async {
    _checkInitialized();
    try {
      final result = await _prefs.setString(key, value);
      _logger.debug('Saved string for key: $key');
      return result;
    } catch (e) {
      _logger.error('Error saving string for key: $key', e);
      throw CacheException('Failed to save data: $e');
    }
  }

  /// Retrieves a string value from local storage.
  String? getString(String key) {
    _checkInitialized();
    try {
      final value = _prefs.getString(key);
      _logger.debug('Retrieved string for key: $key');
      return value;
    } catch (e) {
      _logger.error('Error retrieving string for key: $key', e);
      throw CacheException('Failed to retrieve data: $e');
    }
  }

  /// Saves a boolean value to local storage.
  Future<bool> setBool(String key, bool value) async {
    _checkInitialized();
    try {
      final result = await _prefs.setBool(key, value);
      _logger.debug('Saved boolean for key: $key');
      return result;
    } catch (e) {
      _logger.error('Error saving boolean for key: $key', e);
      throw CacheException('Failed to save data: $e');
    }
  }

  /// Retrieves a boolean value from local storage.
  bool? getBool(String key) {
    _checkInitialized();
    try {
      final value = _prefs.getBool(key);
      _logger.debug('Retrieved boolean for key: $key');
      return value;
    } catch (e) {
      _logger.error('Error retrieving boolean for key: $key', e);
      throw CacheException('Failed to retrieve data: $e');
    }
  }

  /// Saves an integer value to local storage.
  Future<bool> setInt(String key, int value) async {
    _checkInitialized();
    try {
      final result = await _prefs.setInt(key, value);
      _logger.debug('Saved integer for key: $key');
      return result;
    } catch (e) {
      _logger.error('Error saving integer for key: $key', e);
      throw CacheException('Failed to save data: $e');
    }
  }

  /// Retrieves an integer value from local storage.
  int? getInt(String key) {
    _checkInitialized();
    try {
      final value = _prefs.getInt(key);
      _logger.debug('Retrieved integer for key: $key');
      return value;
    } catch (e) {
      _logger.error('Error retrieving integer for key: $key', e);
      throw CacheException('Failed to retrieve data: $e');
    }
  }

  /// Saves a double value to local storage.
  Future<bool> setDouble(String key, double value) async {
    _checkInitialized();
    try {
      final result = await _prefs.setDouble(key, value);
      _logger.debug('Saved double for key: $key');
      return result;
    } catch (e) {
      _logger.error('Error saving double for key: $key', e);
      throw CacheException('Failed to save data: $e');
    }
  }

  /// Retrieves a double value from local storage.
  double? getDouble(String key) {
    _checkInitialized();
    try {
      final value = _prefs.getDouble(key);
      _logger.debug('Retrieved double for key: $key');
      return value;
    } catch (e) {
      _logger.error('Error retrieving double for key: $key', e);
      throw CacheException('Failed to retrieve data: $e');
    }
  }

  /// Saves a list of strings to local storage.
  Future<bool> setStringList(String key, List<String> value) async {
    _checkInitialized();
    try {
      final result = await _prefs.setStringList(key, value);
      _logger.debug('Saved string list for key: $key');
      return result;
    } catch (e) {
      _logger.error('Error saving string list for key: $key', e);
      throw CacheException('Failed to save data: $e');
    }
  }

  /// Retrieves a list of strings from local storage.
  List<String>? getStringList(String key) {
    _checkInitialized();
    try {
      final value = _prefs.getStringList(key);
      _logger.debug('Retrieved string list for key: $key');
      return value;
    } catch (e) {
      _logger.error('Error retrieving string list for key: $key', e);
      throw CacheException('Failed to retrieve data: $e');
    }
  }

  /// Saves an object to local storage by converting it to JSON.
  Future<bool> setObject(String key, Object value) async {
    _checkInitialized();
    try {
      final jsonString = json.encode(value);
      final result = await _prefs.setString(key, jsonString);
      _logger.debug('Saved object for key: $key');
      return result;
    } catch (e) {
      _logger.error('Error saving object for key: $key', e);
      throw CacheException('Failed to save data: $e');
    }
  }

  /// Retrieves an object from local storage and converts it from JSON.
  Map<String, dynamic>? getObject(String key) {
    _checkInitialized();
    try {
      final jsonString = _prefs.getString(key);
      if (jsonString == null) {
        return null;
      }
      final value = json.decode(jsonString) as Map<String, dynamic>;
      _logger.debug('Retrieved object for key: $key');
      return value;
    } catch (e) {
      _logger.error('Error retrieving object for key: $key', e);
      throw CacheException('Failed to retrieve data: $e');
    }
  }

  /// Checks if a key exists in local storage.
  bool containsKey(String key) {
    _checkInitialized();
    try {
      final result = _prefs.containsKey(key);
      return result;
    } catch (e) {
      _logger.error('Error checking key: $key', e);
      throw CacheException('Failed to check key: $e');
    }
  }

  /// Removes a value from local storage.
  Future<bool> remove(String key) async {
    _checkInitialized();
    try {
      final result = await _prefs.remove(key);
      _logger.debug('Removed value for key: $key');
      return result;
    } catch (e) {
      _logger.error('Error removing value for key: $key', e);
      throw CacheException('Failed to remove data: $e');
    }
  }

  /// Clears all values from local storage.
  Future<bool> clear() async {
    _checkInitialized();
    try {
      final result = await _prefs.clear();
      _logger.debug('Cleared all values from local storage');
      return result;
    } catch (e) {
      _logger.error('Error clearing local storage', e);
      throw CacheException('Failed to clear data: $e');
    }
  }

  /// Saves the authentication token to local storage.
  Future<bool> saveAuthToken(String token) async {
    return await setString(AppConstants.authTokenKey, token);
  }

  /// Retrieves the authentication token from local storage.
  String? getAuthToken() {
    return getString(AppConstants.authTokenKey);
  }

  /// Removes the authentication token from local storage.
  Future<bool> removeAuthToken() async {
    return await remove(AppConstants.authTokenKey);
  }

  /// Saves the user data to local storage.
  Future<bool> saveUserData(Map<String, dynamic> userData) async {
    return await setObject(AppConstants.userDataKey, userData);
  }

  /// Retrieves the user data from local storage.
  Map<String, dynamic>? getUserData() {
    return getObject(AppConstants.userDataKey);
  }

  /// Removes the user data from local storage.
  Future<bool> removeUserData() async {
    return await remove(AppConstants.userDataKey);
  }

  /// Saves the cart data to local storage.
  Future<bool> saveCartData(List<Map<String, dynamic>> cartItems) async {
    return await setObject(AppConstants.cartDataKey, {'items': cartItems});
  }

  /// Retrieves the cart data from local storage.
  List<Map<String, dynamic>>? getCartData() {
    final cartData = getObject(AppConstants.cartDataKey);
    if (cartData == null) {
      return null;
    }
    return List<Map<String, dynamic>>.from(cartData['items']);
  }

  /// Saves the wishlist data to local storage.
  Future<bool> saveWishlistData(List<String> productIds) async {
    return await setStringList(AppConstants.wishlistDataKey, productIds);
  }

  /// Retrieves the wishlist data from local storage.
  List<String>? getWishlistData() {
    return getStringList(AppConstants.wishlistDataKey);
  }
}