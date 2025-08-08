import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:e_commerce/core/data/repositories/base_repository_impl.dart';
import 'package:e_commerce/core/domain/repositories/base_repository.dart';
import 'package:e_commerce/core/network/api_client.dart';
import 'package:e_commerce/core/utils/local_storage_service.dart';
import 'package:e_commerce/core/utils/logger.dart';
import 'package:e_commerce/core/utils/navigation_service.dart';

// Auth feature imports
import 'package:e_commerce/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:e_commerce/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:e_commerce/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:e_commerce/features/auth/domain/repositories/auth_repository.dart';
import 'package:e_commerce/features/auth/domain/usecases/get_current_user_usecase.dart';
import 'package:e_commerce/features/auth/domain/usecases/login_usecase.dart';
import 'package:e_commerce/features/auth/domain/usecases/logout_usecase.dart';
import 'package:e_commerce/features/auth/domain/usecases/register_usecase.dart';
import 'package:e_commerce/features/auth/presentation/bloc/auth_bloc.dart';

/// Service locator instance for dependency injection.
final GetIt sl = GetIt.instance;

/// Initializes the service locator with all the dependencies.
/// 
/// This function should be called at the start of the application.
Future<void> initServiceLocator() async {
  // Core
  sl.registerLazySingleton<LoggerService>(() => LoggerService());
  sl.registerLazySingleton<NavigationService>(() => NavigationService());
  
  // Network
  sl.registerLazySingleton<Dio>(() => Dio());
  sl.registerLazySingleton<ApiClient>(() => ApiClient());
  
  // Local Storage
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerSingleton<SharedPreferences>(sharedPreferences);
  
  sl.registerLazySingleton<FlutterSecureStorage>(() => const FlutterSecureStorage());
  
  sl.registerLazySingleton<LocalStorageService>(
    () => LocalStorageService(
      preferences: sl<SharedPreferences>(),
      secureStorage: sl<FlutterSecureStorage>(),
    ),
  );
  print('LocalStorageService registered');
  
  // Repositories
  sl.registerLazySingleton<BaseRepository>(() => BaseRepositoryImpl());
  
  // Register feature-specific dependencies
  await _registerAuthDependencies();
  await _registerHomeDependencies();
  await _registerProductDependencies();
  await _registerCartDependencies();
  await _registerWishlistDependencies();
  await _registerCheckoutDependencies();
  await _registerOrderDependencies();
  await _registerProfileDependencies();
}

/// Registers dependencies for the authentication feature.
Future<void> _registerAuthDependencies() async {
  // Data sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(apiClient: sl()),
  );
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(localStorageService: sl()),
  );

  // Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton<LoginUseCase>(() => LoginUseCase(sl<AuthRepository>()));
  sl.registerLazySingleton<RegisterUseCase>(() => RegisterUseCase(sl<AuthRepository>()));
  sl.registerLazySingleton<LogoutUseCase>(() => LogoutUseCase(sl<AuthRepository>()));
  sl.registerLazySingleton<GetCurrentUserUseCase>(() => GetCurrentUserUseCase(sl<AuthRepository>()));

  // BLoC
  sl.registerFactory<AuthBloc>(() => AuthBloc(
    loginUseCase: sl<LoginUseCase>(),
    registerUseCase: sl<RegisterUseCase>(),
    logoutUseCase: sl<LogoutUseCase>(),
    getCurrentUserUseCase: sl<GetCurrentUserUseCase>(),
  ));
}

/// Registers dependencies for the home feature.
Future<void> _registerHomeDependencies() async {
  // TODO: Register home data sources, repositories, and use cases
}

/// Registers dependencies for the product feature.
Future<void> _registerProductDependencies() async {
  // TODO: Register product data sources, repositories, and use cases
}

/// Registers dependencies for the cart feature.
Future<void> _registerCartDependencies() async {
  // TODO: Register cart data sources, repositories, and use cases
}

/// Registers dependencies for the wishlist feature.
Future<void> _registerWishlistDependencies() async {
  // TODO: Register wishlist data sources, repositories, and use cases
}

/// Registers dependencies for the checkout feature.
Future<void> _registerCheckoutDependencies() async {
  // TODO: Register checkout data sources, repositories, and use cases
}

/// Registers dependencies for the order feature.
Future<void> _registerOrderDependencies() async {
  // TODO: Register order data sources, repositories, and use cases
}

/// Registers dependencies for the profile feature.
Future<void> _registerProfileDependencies() async {
  // TODO: Register profile data sources, repositories, and use cases
}