import 'package:dartz/dartz.dart';
import 'package:e_commerce/core/domain/repositories/base_repository.dart';
import 'package:e_commerce/core/errors/failures.dart';
import 'package:e_commerce/features/auth/domain/entities/user.dart';

abstract class AuthRepository extends BaseRepository {
  Future<Either<Failure, User>> login(String email, String password);
  Future<Either<Failure, User>> register(String name, String email, String password);
  Future<Either<Failure, void>> logout();
  Future<Either<Failure, User>> getCurrentUser();
  Future<Either<Failure, void>> forgotPassword(String email);
  Future<Either<Failure, void>> resetPassword(String token, String newPassword);
  Future<Either<Failure, void>> updateProfile(User user);
  Future<Either<Failure, void>> changePassword(String currentPassword, String newPassword);
}