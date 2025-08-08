import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:e_commerce/core/domain/repositories/base_repository.dart';
import 'package:e_commerce/core/errors/exceptions.dart';
import 'package:e_commerce/core/errors/failures.dart';
import 'package:e_commerce/core/utils/logger.dart';

/// Implementation of the [BaseRepository] interface.
/// 
/// This class provides the implementation for the [execute] method,
/// which handles exceptions and converts them to failures.
class BaseRepositoryImpl implements BaseRepository {
  final LoggerService _logger = LoggerService();

  @override
  Future<Either<Failure, T>> execute<T>(Future<T> Function() body) async {
    try {
      final result = await body();
      return Right(result);
    } on NetworkException catch (e) {
      _logger.error('NetworkException: ${e.message}');
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      _logger.error('ServerException: ${e.message}');
      return Left(ServerFailure(e.message, e.code));
    } on TimeoutException catch (e) {
      _logger.error('TimeoutException: ${e.message}');
      return Left(TimeoutFailure(e.message, e.code));
    } on BadRequestException catch (e) {
      _logger.error('BadRequestException: ${e.message}');
      return Left(ValidationFailure(e.message, null, e.code));
    } on UnauthorizedException catch (e) {
      _logger.error('UnauthorizedException: ${e.message}');
      return Left(AuthFailure(e.message, e.code));
    } on NotFoundException catch (e) {
      _logger.error('NotFoundException: ${e.message}');
      return Left(NotFoundFailure(e.message, e.code));
    } on ValidationException catch (e) {
      _logger.error('ValidationException: ${e.message}');
      return Left(ValidationFailure(e.message, e.errors, e.code));
    } on AuthenticationException catch (e) {
      _logger.error('AuthenticationException: ${e.message}');
      return Left(AuthFailure(e.message, e.code));
    } on PermissionException catch (e) {
      _logger.error('PermissionException: ${e.message}');
      return Left(PermissionFailure(e.message, e.code));
    } on CacheException catch (e) {
      _logger.error('CacheException: ${e.message}');
      return Left(CacheFailure(e.message, e.code));
    } on DioException catch (e) {
      _logger.error('DioException: ${e.message}');
      return Left(ServerFailure(e.message ?? 'An error occurred with the network request', e.response?.statusCode?.toString()));
    } on SocketException catch (e) {
      _logger.error('SocketException: ${e.message}');
      return Left(NetworkFailure(e.message));
    } catch (e) {
      _logger.error('Unknown error: $e');
      return Left(UnknownFailure(e.toString()));
    }
  }
}