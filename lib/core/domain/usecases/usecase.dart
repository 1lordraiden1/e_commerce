import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:e_commerce/core/errors/failures.dart';

/// A base class for all use cases in the application.
/// 
/// This abstract class defines the contract for all use cases. Each use case
/// should extend this class and implement the [call] method.
/// 
/// The [call] method takes a parameter of type [Params] and returns a [Future]
/// that resolves to an [Either] containing either a [Failure] or a result of type [Type].
/// 
/// Example usage:
/// ```dart
/// class GetUser extends UseCase<User, UserParams> {
///   final UserRepository repository;
///   
///   GetUser(this.repository);
///   
///   @override
///   Future<Either<Failure, User>> call(UserParams params) {
///     return repository.getUser(params.id);
///   }
/// }
/// ```
abstract class UseCase<Type, Params> {
  Future<Either<Failure, Type>> call(Params params);
}

/// A special case of [UseCase] that doesn't require any parameters.
/// 
/// This abstract class is used for use cases that don't need any parameters.
/// It uses [NoParams] as the parameter type.
/// 
/// Example usage:
/// ```dart
/// class GetCurrentUser extends UseCaseNoParams<User> {
///   final UserRepository repository;
///   
///   GetCurrentUser(this.repository);
///   
///   @override
///   Future<Either<Failure, User>> call(NoParams params) {
///     return repository.getCurrentUser();
///   }
/// }
/// ```
abstract class UseCaseNoParams<Type> extends UseCase<Type, NoParams> {}

/// A class representing no parameters.
/// 
/// This class is used when a use case doesn't require any parameters.
class NoParams extends Equatable {
  @override
  List<Object> get props => [];
}