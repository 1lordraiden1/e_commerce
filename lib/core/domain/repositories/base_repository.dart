import 'package:dartz/dartz.dart';
import 'package:e_commerce/core/errors/failures.dart';

/// Base repository interface that enforces the Either pattern for error handling.
/// 
/// This interface should be extended by all repository interfaces in the domain layer.
/// It ensures that all repository methods return an [Either] type, which can contain
/// either a [Failure] or a successful result of type [T].
abstract class BaseRepository {
  /// Executes a data source call and handles exceptions.
  /// 
  /// This method is used internally by repositories to wrap data source calls
  /// and convert exceptions to failures.
  /// 
  /// Example usage:
  /// ```dart
  /// @override
  /// Future<Either<Failure, User>> getUser(int id) async {
  ///   return await execute<User>(() async {
  ///     final user = await userDataSource.getUser(id);
  ///     return user;
  ///   });
  /// }
  /// ```
  Future<Either<Failure, T>> execute<T>(Future<T> Function() body);
}