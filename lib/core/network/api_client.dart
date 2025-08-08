import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:e_commerce/core/constants/app_constants.dart';
import 'package:e_commerce/core/errors/exceptions.dart';
import 'package:e_commerce/core/utils/logger.dart';

class ApiClient {
  late final Dio _dio;
  final LoggerService _logger = LoggerService();

  ApiClient() {
    _dio = Dio(
      BaseOptions(
        baseUrl: dotenv.env['API_BASE_URL'] ?? AppConstants.baseUrl,
        connectTimeout: Duration(milliseconds: AppConstants.connectionTimeout),
        receiveTimeout: Duration(milliseconds: AppConstants.receiveTimeout),
        responseType: ResponseType.json,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    _setupInterceptors();
  }

  void _setupInterceptors() {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          _logger.debug('REQUEST[${options.method}] => PATH: ${options.path}');
          return handler.next(options);
        },
        onResponse: (response, handler) {
          _logger.debug('RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path}');
          return handler.next(response);
        },
        onError: (DioException e, handler) {
          _logger.error('ERROR[${e.response?.statusCode}] => PATH: ${e.requestOptions.path}');
          return handler.next(e);
        },
      ),
    );
  }

  void setAuthToken(String token) {
    _dio.options.headers['Authorization'] = 'Bearer $token';
  }

  void removeAuthToken() {
    _dio.options.headers.remove('Authorization');
  }

  Future<dynamic> get(String endpoint, {Map<String, dynamic>? queryParameters}) async {
    try {
      final response = await _dio.get(
        endpoint,
        queryParameters: queryParameters,
      );
      return _processResponse(response);
    } on DioException catch (e) {
      _handleDioException(e);
    } on SocketException {
      throw NetworkException(AppConstants.networkErrorMessage);
    } catch (e) {
      throw UnknownException(AppConstants.unknownErrorMessage);
    }
  }

  Future<dynamic> post(String endpoint, {dynamic data, Map<String, dynamic>? queryParameters}) async {
    try {
      final response = await _dio.post(
        endpoint,
        data: data,
        queryParameters: queryParameters,
      );
      return _processResponse(response);
    } on DioException catch (e) {
      _handleDioException(e);
    } on SocketException {
      throw NetworkException(AppConstants.networkErrorMessage);
    } catch (e) {
      throw UnknownException(AppConstants.unknownErrorMessage);
    }
  }

  Future<dynamic> put(String endpoint, {dynamic data, Map<String, dynamic>? queryParameters}) async {
    try {
      final response = await _dio.put(
        endpoint,
        data: data,
        queryParameters: queryParameters,
      );
      return _processResponse(response);
    } on DioException catch (e) {
      _handleDioException(e);
    } on SocketException {
      throw NetworkException(AppConstants.networkErrorMessage);
    } catch (e) {
      throw UnknownException(AppConstants.unknownErrorMessage);
    }
  }

  Future<dynamic> patch(String endpoint, {dynamic data, Map<String, dynamic>? queryParameters}) async {
    try {
      final response = await _dio.patch(
        endpoint,
        data: data,
        queryParameters: queryParameters,
      );
      return _processResponse(response);
    } on DioException catch (e) {
      _handleDioException(e);
    } on SocketException {
      throw NetworkException(AppConstants.networkErrorMessage);
    } catch (e) {
      throw UnknownException(AppConstants.unknownErrorMessage);
    }
  }

  Future<dynamic> delete(String endpoint, {dynamic data, Map<String, dynamic>? queryParameters}) async {
    try {
      final response = await _dio.delete(
        endpoint,
        data: data,
        queryParameters: queryParameters,
      );
      return _processResponse(response);
    } on DioException catch (e) {
      _handleDioException(e);
    } on SocketException {
      throw NetworkException(AppConstants.networkErrorMessage);
    } catch (e) {
      throw UnknownException(AppConstants.unknownErrorMessage);
    }
  }

  dynamic _processResponse(Response response) {
    switch (response.statusCode) {
      case 200:
      case 201:
      case 202:
      case 204:
        return response.data;
      case 400:
        throw BadRequestException(response.data.toString());
      case 401:
      case 403:
        throw UnauthorizedException(response.data.toString());
      case 404:
        throw NotFoundException(response.data.toString());
      case 500:
      default:
        throw ServerException(AppConstants.serverErrorMessage);
    }
  }

  Never _handleDioException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        throw TimeoutException(AppConstants.timeoutErrorMessage);
      case DioExceptionType.badResponse:
        switch (e.response?.statusCode) {
          case 400:
            throw BadRequestException(e.response?.data.toString() ?? AppConstants.validationErrorMessage);
          case 401:
          case 403:
            throw UnauthorizedException(e.response?.data.toString() ?? AppConstants.authErrorMessage);
          case 404:
            throw NotFoundException(e.response?.data.toString() ?? 'Resource not found');
          case 500:
          default:
            throw ServerException(e.response?.data.toString() ?? AppConstants.serverErrorMessage);
        }
      case DioExceptionType.cancel:
        throw RequestCancelledException('Request was cancelled');
      case DioExceptionType.unknown:
      default:
        if (e.error is SocketException) {
          throw NetworkException(AppConstants.networkErrorMessage);
        }
        throw UnknownException(e.error.toString());
    }
  }
}