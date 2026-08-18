import 'package:dio/dio.dart';
import '../../domain/entities/current_rate.dart';
import '../../domain/entities/daily_rate.dart';
import '../../domain/exchange_rate_failure.dart';
import '../../domain/repositories/exchange_rate_repository.dart';
import '../../../../core/utils/close_diff_calculator.dart';
import '../datasources/exchange_rate_remote_data_source.dart';

// Implementation of the ExchangeRateRepository interface that fetches data from a remote data source and handles caching and error mapping.
class ExchangeRateRepositoryImpl implements ExchangeRateRepository {
  final ExchangeRateRemoteDataSource remote;

  ExchangeRateRepositoryImpl(this.remote);

  @override
  Future<CurrentRate> getCurrentRate({required String fromSymbol}) async {
    try {
      final dto = await remote.getCurrentRate(fromSymbol);
      final entity = dto.toEntity();
      return entity;
    } on DioException catch (e) {
      throw ExchangeRateFailure(_mapDioError(e));
    }
  }

  @override
  Future<List<DailyRate>> getLast30Days({required String fromSymbol}) async {
    try {
      final dtos = await remote.getDailyRates(fromSymbol, days: 31);

      // Sort the list of daily rates by date in descending order
      final sorted = dtos.map((d) => d.toEntity()).toList()
        ..sort((a, b) => b.date.compareTo(a.date));

      // Calculate the difference between consecutive daily rates and attach it to each DailyRate entity
      final withDiff = attachCloseDiff(sorted);

      // Return only the last 30 days of data
      return withDiff.take(30).toList();
    } on DioException catch (e) {
      throw ExchangeRateFailure(_mapDioError(e));
    }
  }

  String _mapDioError(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      return 'Tempo de conexão esgotado. Tente novamente.';
    }
    if (e.response?.statusCode == 404) {
      return 'Código de moeda não encontrado.';
    }
    return 'Não foi possível buscar a cotação agora.';
  }
}
