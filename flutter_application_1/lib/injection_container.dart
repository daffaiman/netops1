import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:dio/dio.dart';

import 'core/network/network_info.dart';

// ================= AUTH =================
import 'features/auth/data/datasources/auth_remote_data_source.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/domain/usecases/login_user.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';

// ================= TASKS =================
import 'features/tasks/data/datasources/task_local_data_source.dart';
import 'features/tasks/data/datasources/task_remote_data_source.dart';
import 'features/tasks/data/repositories/task_repository_impl.dart';
import 'features/tasks/domain/repositories/task_repository.dart';
import 'features/tasks/domain/usecases/get_todays_tasks.dart';
import 'features/tasks/presentation/bloc/task_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  sl.allowReassignment = true;

  if (kDebugMode) debugPrint('🔵 Init DI Container');

  // ================= AUTH =================

  // BLoC
  sl.registerFactory(
    () => AuthBloc(loginUser: sl()),
  );

  // Usecase
  sl.registerLazySingleton(
    () => LoginUser(sl()),
  );

  // Repository (POSitional parameter)
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl()),
  );

  // Remote Data Source (POSitional parameter)
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(sl()),
  );

  // ================= TASKS =================

  // BLoC
  sl.registerFactory(
    () => TaskBloc(getTodaysTasks: sl()),
  );

  // Usecase
  sl.registerLazySingleton(
    () => GetTodaysTasks(sl()),
  );

  // Repository
  sl.registerLazySingleton<TaskRepository>(
    () => TaskRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // Data Sources
  sl.registerLazySingleton<TaskRemoteDataSource>(
    () => TaskRemoteDataSourceImpl(sl()),
  );

  sl.registerLazySingleton<TaskLocalDataSource>(
    () => TaskLocalDataSourceImpl(),
  );

  // ================= CORE =================
  sl.registerLazySingleton<NetworkInfo>(
    () => NetworkInfoImpl(sl()),
  );

  // ================= EXTERNAL =================
  sl.registerLazySingleton<InternetConnection>(
    () => InternetConnection(),
  );

  sl.registerLazySingleton<Dio>(
    () => Dio(
      BaseOptions(
        baseUrl: 'http://192.168.31.86:5000',
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {'Content-Type': 'application/json'},
      ),
    ),
  );

  if (kDebugMode) debugPrint('🟢 DI Ready');
}
