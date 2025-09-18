// lib/injection/injection_container.dart
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zybo_test/features/auth/domain/usecases/login_use_case.dart';
import 'package:zybo_test/features/auth/domain/usecases/register_use_case.dart';

import '../core/services/navigation_service.dart';
import '../features/auth/data/datasources/auth_local_data_source.dart';
import '../features/auth/data/datasources/auth_remote_data_source.dart';
import '../features/auth/data/repositories/auth_repository_impl.dart';
import '../features/auth/domain/repositories/auth_repository.dart';
import '../features/auth/presentation/bloc/auth_bloc.dart';

import '../features/splash/presentation/bloc/splash_bloc.dart';
import '../features/home/data/datasources/home_remote_data_source.dart';
import '../features/home/data/repositories/home_repository_impl.dart';
import '../features/home/domain/repositories/home_repository.dart';
import '../features/home/domain/usecases/add_remove_wishlist_use_case.dart';
import '../features/home/domain/usecases/get_banners_use_case.dart';
import '../features/home/domain/usecases/get_products_use_case.dart';
import '../features/home/domain/usecases/get_wishlist_products_use_case.dart';
import '../features/home/domain/usecases/search_products_use_case.dart';
import '../features/home/presentation/bloc/home_bloc.dart';
import '../features/profile/data/datasources/profile_remote_data_source.dart';
import '../features/profile/data/repositories/profile_repository_impl.dart';
import '../features/profile/domain/repositories/profile_repository.dart';
import '../features/profile/domain/usecases/get_user_profile_use_case.dart'; 
import '../features/profile/presentation/bloc/profile_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // External Dependencies
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton(() => http.Client());

  // Core
  sl.registerLazySingleton(() => NavigationService());

  //! Features - Splash
  sl.registerFactory(() => SplashBloc(navService: sl()));

  //! Features - Auth
  // Bloc: AuthBloc
  sl.registerFactory(() => AuthBloc(
        repository: sl(),
        navService: sl(),
        registerUseCase: sl(),
      ));

  // Use cases: LoginUseCase
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  // Use cases: RegisterUseCase
  sl.registerLazySingleton(() => RegisterUseCase(sl()));

  // Repository: AuthRepository (interface) implemented by AuthRepositoryImpl
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remote: sl(), local: sl()),
  );

  // Data sources: AuthRemoteDataSource (interface) implemented by AuthRemoteDataSourceImpl
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(client: sl()),
  );

  // Data sources: AuthLocalDataSource (interface) implemented by AuthLocalDataSourceImpl
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(sharedPreferences: sl()),
  );

  //! Features - Home
  // Bloc: HomeBloc
  sl.registerFactory(() => HomeBloc(
        getBannersUseCase: sl(),
        getProductsUseCase: sl(),
        addRemoveWishlistUseCase: sl(),
        getWishlistProductsUseCase: sl(),
        searchProductsUseCase: sl(),
      ));

  // Use cases: GetBannersUseCase
  sl.registerLazySingleton(() => GetBannersUseCase(sl()));
  // Use cases: GetProductsUseCase
  sl.registerLazySingleton(() => GetProductsUseCase(sl()));
  // Use cases: AddRemoveWishlistUseCase
  sl.registerLazySingleton(() => AddRemoveWishlistUseCase(sl()));
  // Use cases: GetWishlistProductsUseCase
  sl.registerLazySingleton(() => GetWishlistProductsUseCase(sl()));
  // Use cases: SearchProductsUseCase
  sl.registerLazySingleton(() => SearchProductsUseCase(sl()));

  // Repository: HomeRepository
  sl.registerLazySingleton<HomeRepository>(
    () => HomeRepositoryImpl(remoteDataSource: sl()),
  );

  // Data sources: HomeRemoteDataSource
  sl.registerLazySingleton<HomeRemoteDataSource>(
    () => HomeRemoteDataSourceImpl(client: sl(), localDataSource: sl()),
  );

  //! Features - Profile (New Feature)
  // Bloc: ProfileBloc
  sl.registerFactory(() => ProfileBloc(getUserProfileUseCase: sl()));

  // Use cases: GetUserProfileUseCase
  sl.registerLazySingleton(() => GetUserProfileUseCase(sl()));

  // Repository: ProfileRepository
  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(remoteDataSource: sl()),
  );

  // Data sources: ProfileRemoteDataSource
  sl.registerLazySingleton<ProfileRemoteDataSource>(
    () => ProfileRemoteDataSourceImpl(client: sl(), localDataSource: sl()),
  );
}
