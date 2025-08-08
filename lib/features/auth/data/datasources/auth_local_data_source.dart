import 'dart:convert';

import 'package:e_commerce/core/constants/app_constants.dart';
import 'package:e_commerce/core/data/datasources/local_storage_service.dart';
import 'package:e_commerce/core/errors/exceptions.dart';
import 'package:e_commerce/features/auth/data/models/user_model.dart';

abstract class AuthLocalDataSource {
  Future<void> cacheUser(UserModel user);
  Future<UserModel> getLastUser();
  Future<void> clearUser();
  Future<bool> isUserLoggedIn();
  Future<void> saveToken(String token);
  Future<String?> getToken();
  Future<void> clearToken();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final LocalStorageService localStorageService;

  AuthLocalDataSourceImpl({required this.localStorageService});

  @override
  Future<void> cacheUser(UserModel user) async {
    try {
      await localStorageService.setObject(AppConstants.userKey, user.toJson());
    } catch (e) {
      throw CacheException('Failed to cache user');
    }
  }

  @override
  Future<UserModel> getLastUser() async {
    try {
      final jsonString = await localStorageService.getObject(
        AppConstants.userKey,
      );
      if (jsonString != null) {
        return UserModel.fromJson(jsonDecode(jsonString.entries.first.value));
      } else {
        throw CacheException('No cached user found');
      }
    } catch (e) {
      throw CacheException('Failed to get cached user');
    }
  }

  @override
  Future<void> clearUser() async {
    try {
      await localStorageService.remove(AppConstants.userKey);
    } catch (e) {
      throw CacheException('Failed to clear user');
    }
  }

  @override
  Future<bool> isUserLoggedIn() async {
    try {
      final token = await localStorageService.getString(AppConstants.tokenKey);
      return token != null && token.isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<void> saveToken(String token) async {
    try {
      await localStorageService.setString(AppConstants.tokenKey, token);
    } catch (e) {
      throw CacheException('Failed to save token');
    }
  }

  @override
  Future<String?> getToken() async {
    try {
      return await localStorageService.getString(AppConstants.tokenKey);
    } catch (e) {
      throw CacheException('Failed to get token');
    }
  }

  @override
  Future<void> clearToken() async {
    try {
      await localStorageService.remove(AppConstants.tokenKey);
    } catch (e) {
      throw CacheException('Failed to clear token');
    }
  }
}
