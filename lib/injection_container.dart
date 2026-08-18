import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'core/network/dio_client.dart';
import 'features/exchange_rate/data/datasources/exchange_rate_remote_data_source.dart';
import 'features/exchange_rate/data/repositories/exchange_rate_repository_impl.dart';
import 'features/exchange_rate/domain/repositories/exchange_rate_repository.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  getIt.registerLazySingleton<Dio>(createDioClient);

  getIt.registerLazySingleton<ExchangeRateRemoteDataSource>(
    () => ExchangeRateRemoteDataSource(getIt<Dio>()),
  );

  getIt.registerLazySingleton<ExchangeRateRepository>(
    () => ExchangeRateRepositoryImpl(getIt<ExchangeRateRemoteDataSource>()),
  );
}