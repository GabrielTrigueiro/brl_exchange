class ExchangeRateFailure implements Exception {
  final String message;
  const ExchangeRateFailure(this.message);
}