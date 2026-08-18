import '../entities/current_rate.dart';
import '../entities/daily_rate.dart';

// Repository interface for fetching exchange rate data
abstract class ExchangeRateRepository {
  Future<CurrentRate> getCurrentRate({required String fromSymbol});
  Future<List<DailyRate>> getLast30Days({required String fromSymbol});
}