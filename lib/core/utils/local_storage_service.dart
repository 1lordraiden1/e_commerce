import 'dart:convert';

import 'package:e_commerce/core/constants/app_constants.dart';
import 'package:e_commerce/core/errors/exceptions.dart';
import 'package:e_commerce/core/utils/logger.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A service for handling local storage operations.
/// 
/// This service provides methods for saving and retrieving data from local storage.
/// It uses SharedPreferences for non-sensitive data and FlutterSecureStorage for sensitive data.
class LocalStorageService {
  final SharedPreferences _preferences;
  final FlutterSecureStorage _secureStorage;
  final LoggerService _logger = LoggerService();

  LocalStorageService({
    required SharedPreferences preferences,
    required FlutterSecureStorage secureStorage,
  }) : _preferences = preferences,
       _secureStorage = secureStorage;

  // Secure Storage Methods (for sensitive data)

  /// Saves the access token to secure storage.
  Future<void> saveAccessToken(String token) async {
    try {
      await _secureStorage.write(key: AppConstants.tokenKey, value: token);
    } catch (e) {
      _logger.error('Error saving access token: $e');
      throw CacheException('Failed to save access token');
    }
  }

  /// Retrieves the access token from secure storage.
  Future<String?> getAccessToken() async {
    try {
      return await _secureStorage.read(key: AppConstants.tokenKey);
    } catch (e) {
      _logger.error('Error getting access token: $e');
      throw CacheException('Failed to get access token');
    }
  }

  /// Removes the access token from secure storage.
  Future<void> removeAccessToken() async {
    try {
      await _secureStorage.delete(key: AppConstants.tokenKey);
    } catch (e) {
      _logger.error('Error removing access token: $e');
      throw CacheException('Failed to remove access token');
    }
  }

  /// Saves the refresh token to secure storage.
  Future<void> saveRefreshToken(String token) async {
    try {
      await _secureStorage.write(key: AppConstants.refreshTokenKey, value: token);
    } catch (e) {
      _logger.error('Error saving refresh token: $e');
      throw CacheException('Failed to save refresh token: $e');
    }
  }

  /// Retrieves the refresh token from secure storage.
  Future<String?> getRefreshToken() async {
    try {
      return await _secureStorage.read(key: AppConstants.refreshTokenKey);
    } catch (e) {
      _logger.error('Error getting refresh token: $e');
      throw CacheException('Failed to get refresh token');
    }
  }

  /// Removes the refresh token from secure storage.
  Future<void> removeRefreshToken() async {
    try {
      await _secureStorage.delete(key: AppConstants.refreshTokenKey);
    } catch (e) {
      _logger.error('Error removing refresh token: $e');
      throw CacheException('Failed to remove refresh token');
    }
  }

  // SharedPreferences Methods (for non-sensitive data)

  /// Saves a string value to shared preferences.
  Future<void> saveString(String key, String value) async {
    try {
      await _preferences.setString(key, value);
    } catch (e) {
      _logger.error('Error saving string: $e');
      throw CacheException('Failed to save string');
    }
  }

  /// Retrieves a string value from shared preferences.
  Future<String?> getString(String key) async {
    try {
      return _preferences.getString(key);
    } catch (e) {
      _logger.error('Error getting string: $e');
      throw CacheException('Failed to get string');
    }
  }

  /// Saves a boolean value to shared preferences.
  Future<void> saveBool(String key, bool value) async {
    try {
      await _preferences.setBool(key, value);
    } catch (e) {
      _logger.error('Error saving boolean: $e');
      throw CacheException('Failed to save boolean');
    }
  }

  /// Retrieves a boolean value from shared preferences.
  Future<bool?> getBool(String key) async {
    try {
      return _preferences.getBool(key);
    } catch (e) {
      _logger.error('Error getting boolean: $e');
      throw CacheException('Failed to get boolean');
    }
  }

  /// Saves an integer value to shared preferences.
  Future<void> saveInt(String key, int value) async {
    try {
      await _preferences.setInt(key, value);
    } catch (e) {
      _logger.error('Error saving integer: $e');
      throw CacheException('Failed to save integer');
    }
  }

  /// Retrieves an integer value from shared preferences.
  Future<int?> getInt(String key) async {
    try {
      return _preferences.getInt(key);
    } catch (e) {
      _logger.error('Error getting integer: $e');
      throw CacheException('Failed to get integer');
    }
  }

  /// Saves a double value to shared preferences.
  Future<void> saveDouble(String key, double value) async {
    try {
      await _preferences.setDouble(key, value);
    } catch (e) {
      _logger.error('Error saving double: $e');
      throw CacheException('Failed to save double');
    }
  }

  /// Retrieves a double value from shared preferences.
  Future<double?> getDouble(String key) async {
    try {
      return _preferences.getDouble(key);
    } catch (e) {
      _logger.error('Error getting double: $e');
      throw CacheException('Failed to get double');
    }
  }

  /// Saves a list of strings to shared preferences.
  Future<void> saveStringList(String key, List<String> value) async {
    try {
      await _preferences.setStringList(key, value);
    } catch (e) {
      _logger.error('Error saving string list: $e');
      throw CacheException('Failed to save string list');
    }
  }

  /// Retrieves a list of strings from shared preferences.
  Future<List<String>?> getStringList(String key) async {
    try {
      return _preferences.getStringList(key);
    } catch (e) {
      _logger.error('Error getting string list: $e');
      throw CacheException('Failed to get string list');
    }
  }

  /// Saves an object to shared preferences by converting it to JSON.
  Future<void> saveObject(String key, Map<String, dynamic> value) async {
    try {
      final jsonString = json.encode(value);
      await _preferences.setString(key, jsonString);
    } catch (e) {
      _logger.error('Error saving object: $e');
      throw CacheException('Failed to save object');
    }
  }

  /// Retrieves an object from shared preferences by parsing JSON.
  Future<Map<String, dynamic>?> getObject(String key) async {
    try {
      final jsonString = _preferences.getString(key);
      if (jsonString == null) return null;
      return json.decode(jsonString) as Map<String, dynamic>;
    } catch (e) {
      _logger.error('Error getting object: $e');
      throw CacheException('Failed to get object');
    }
  }

  /// Removes a value from shared preferences.
  Future<void> remove(String key) async {
    try {
      await _preferences.remove(key);
    } catch (e) {
      _logger.error('Error removing value: $e');
      throw CacheException('Failed to remove value');
    }
  }

  /// Checks if a key exists in shared preferences.
  bool containsKey(String key) {
    try {
      return _preferences.containsKey(key);
    } catch (e) {
      _logger.error('Error checking if key exists: $e');
      throw CacheException('Failed to check if key exists');
    }
  }

  /// Checks if the user is on first launch.
  Future<bool> isFirstLaunch() async {
    try {
      return !(_preferences.getBool(AppConstants.onboardingKey) ?? false);
    } catch (e) {
      _logger.error('Error checking if first launch: $e');
      return true; // Default to true if there's an error
    }
  }

  /// Sets the first launch as completed.
  Future<void> setFirstLaunchCompleted() async {
    try {
      await _preferences.setBool(AppConstants.onboardingKey, true);
    } catch (e) {
      _logger.error('Error setting first launch completed: $e');
      throw CacheException('Failed to set first launch completed');
    }
  }

  /// Saves the theme setting.
  Future<void> saveTheme(String theme) async {
    try {
      await _preferences.setString(AppConstants.themeKey, theme);
    } catch (e) {
      _logger.error('Error saving theme: $e');
      throw CacheException('Failed to save theme');
    }
  }

  /// Retrieves the theme setting.
  Future<String?> getTheme() async {
    try {
      return _preferences.getString(AppConstants.themeKey);
    } catch (e) {
      _logger.error('Error getting theme: $e');
      throw CacheException('Failed to get theme');
    }
  }

  /// Saves the locale setting.
  Future<void> saveLocale(String locale) async {
    try {
      await _preferences.setString(AppConstants.languageKey, locale);
    } catch (e) {
      _logger.error('Error saving locale: $e');
      throw CacheException('Failed to save locale');
    }
  }

  /// Retrieves the locale setting.
  Future<String?> getLocale() async {
    try {
      return _preferences.getString(AppConstants.languageKey);
    } catch (e) {
      _logger.error('Error getting locale: $e');
      throw CacheException('Failed to get locale');
    }
  }

  /// Clears all data from both secure storage and shared preferences.
  Future<void> clearAll() async {
    try {
      await _secureStorage.deleteAll();
      await _preferences.clear();
    } catch (e) {
      _logger.error('Error clearing all data: $e');
      throw CacheException('Failed to clear all data');
    }
  }
}