import 'package:dartz/dartz.dart';
import 'package:e_commerce/core/data/repositories/base_repository_impl.dart';
import 'package:e_commerce/core/errors/exceptions.dart';
import 'package:e_commerce/core/errors/failures.dart';
import 'package:e_commerce/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:e_commerce/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:e_commerce/features/auth/domain/entities/user.dart';
import 'package:e_commerce/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl extends BaseRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, User>> login(String email, String password) async {
    return execute<User>(() async {
      final user = await remoteDataSource.login(email, password);
      await localDataSource.cacheUser(user);
      return user;
    });
  }

  @override
  Future<Either<Failure, User>> register(String name, String email, String password) async {
    return execute<User>(() async {
      final user = await remoteDataSource.register(name, email, password);
      await localDataSource.cacheUser(user);
      return user;
    });
  }

  @override
  Future<Either<Failure, void>> logout() async {
    return execute<void>(() async {
      await remoteDataSource.logout();
      await localDataSource.clearUser();
      await localDataSource.clearToken();
    });
  }

  @override
  Future<Either<Failure, User>> getCurrentUser() async {
    return execute<User>(() async {
      final isLoggedIn = await localDataSource.isUserLoggedIn();
      if (!isLoggedIn) {
        throw AuthenticationException('User is not logged in');
      }
      
      try {
        // Try to get user from remote
        final user = await remoteDataSource.getCurrentUser();
        await localDataSource.cacheUser(user);
        return user;
      } catch (e) {
        // If remote fails, try to get from local cache
        return await localDataSource.getLastUser();
      }
    });
  }

  @override
  Future<Either<Failure, void>> forgotPassword(String email) async {
    return execute<void>(() async {
      await remoteDataSource.forgotPassword(email);
    });
  }

  @override
  Future<Either<Failure, void>> resetPassword(String token, String newPassword) async {
    return execute<void>(() async {
      await remoteDataSource.resetPassword(token, newPassword);
    });
  }

  @override
  Future<Either<Failure, void>> updateProfile(User user) async {
    return execute<void>(() async {
      await remoteDataSource.updateProfile(user as dynamic);
      await localDataSource.cacheUser(user as dynamic);
    });
  }

  @override
  Future<Either<Failure, void>> changePassword(String currentPassword, String newPassword) async {
    return execute<void>(() async {
      await remoteDataSource.changePassword(currentPassword, newPassword);
    });
  }
}