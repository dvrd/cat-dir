import 'package:cat_directory_app/core/network/dio_client.dart';
import 'package:cat_directory_app/features/breeds/data/datasources/breeds_remote_datasource.dart';
import 'package:cat_directory_app/features/breeds/data/repositories/breeds_repository_impl.dart';
import 'package:cat_directory_app/features/breeds/domain/repositories/breeds_repository.dart';
import 'package:cat_directory_app/features/breeds/domain/usecases/get_breeds_usecase.dart';
import 'package:cat_directory_app/features/breeds/presentation/bloc/breeds_bloc.dart';
import 'package:cat_directory_app/features/fact/data/datasources/fact_remote_datasource.dart';
import 'package:cat_directory_app/features/fact/data/repositories/fact_repository_impl.dart';
import 'package:cat_directory_app/features/fact/domain/repositories/fact_repository.dart';
import 'package:cat_directory_app/features/fact/domain/usecases/get_fact_usecase.dart';
import 'package:cat_directory_app/features/fact/presentation/cubit/fact_cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Core
  sl.registerLazySingleton<DioClient>(() => DioClient());

  // Hive box
  final breedsBox = await Hive.openBox<String>('breeds_cache');
  sl.registerSingleton(breedsBox);

  // Breeds
  sl.registerLazySingleton<BreedsRemoteDataSource>(
    () => BreedsRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<BreedsRepository>(
    () => BreedsRepositoryImpl(
      remoteDataSource: sl(),
      cacheBox: sl(),
    ),
  );
  sl.registerLazySingleton(() => GetBreedsUseCase(sl()));
  sl.registerFactory(() => BreedsBloc(sl()));

  // Fact
  sl.registerLazySingleton<FactRemoteDataSource>(
    () => FactRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<FactRepository>(
    () => FactRepositoryImpl(sl()),
  );
  sl.registerLazySingleton(() => GetFactUseCase(sl()));
  sl.registerFactory(() => FactCubit(sl()));
}
