import 'package:dio/dio.dart';
import '../models/current_rate_dto.dart';
import '../models/daily_rate_dto.dart';

// Responsible for fetching data from the remote API and converting it into DTOs
class ExchangeRateRemoteDataSource {
  final Dio dio;
  ExchangeRateRemoteDataSource(this.dio);

  Future<CurrentRateDto> getCurrentRate(String fromSymbol) async {
    final response = await dio.get(
      '/currentExchangeRate',
      queryParameters: {'from_symbol': fromSymbol, 'to_symbol': 'BRL'},
    );
    final json = response.data as Map<String, dynamic>;
    return CurrentRateDto.fromJson(json);
  }

  Future<List<DailyRateDto>> getDailyRates(
    String fromSymbol, {
    int days = 31,
  }) async {
    final response = await dio.get(
      '/dailyExchangeRate',
      queryParameters: {
        'from_symbol': fromSymbol,
        'to_symbol': 'BRL',
        'days': days,
      },
    );
    final json = response.data as Map<String, dynamic>;
    final list = json['data'] as List<dynamic>;
    return list
        .map((e) => DailyRateDto.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
