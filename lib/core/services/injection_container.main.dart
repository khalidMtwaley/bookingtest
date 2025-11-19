part of 'injection_container.dart';

final sl = GetIt.instance;
Future<void> initDependencies() async {

  sl.registerLazySingleton<Dio>(() => Dio());

  sl.registerFactory(() => InternetConnection());
  sl.registerLazySingleton<AppInterceptors>(() => AppInterceptors());

  sl.registerFactory<ConnectionChecker>(() => ConnectionCheckerImpl(sl()));
  sl.registerLazySingleton<DioConsumer>(() => DioConsumer(client: sl()));
  sl.registerLazySingleton<ApiConsumer>(() => DioConsumer(client: sl()));
    sl.registerFactory<AuthCubit>(() => AuthCubit(sl()));
    sl.registerFactory<BookingCubit>(() => BookingCubit(sl()));
    sl.registerFactory<BusinessCubit>(() => BusinessCubit(sl()));
    sl.registerFactory<ClassesCubit>(() => ClassesCubit(sl()));

     
  sl.registerLazySingleton<AuthRepo>(() => AuthRepoImpl(sl()));
  sl.registerLazySingleton<BookingRepo>(() => BookingRepoImpl(sl()));
  sl.registerLazySingleton<BusinessRepo>(() => BusinessRepoImpl(sl()));
  sl.registerLazySingleton<ClassesRepo>(() => ClassesRepoImpl(sl()));

}
