import 'package:bloc_test/bloc_test.dart';
import 'package:brl_exchange/features/exchange_rate/domain/entities/current_rate.dart';
import 'package:brl_exchange/features/exchange_rate/domain/exchange_rate_failure.dart';
import 'package:brl_exchange/features/exchange_rate/domain/repositories/exchange_rate_repository.dart';
import 'package:brl_exchange/features/exchange_rate/presentation/cubit/exchange_rate_cubit.dart';
import 'package:brl_exchange/features/exchange_rate/presentation/cubit/exchange_rate_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockExchangeRateRepository extends Mock
    implements ExchangeRateRepository {}

void main() {
  late MockExchangeRateRepository repository;

  setUp(() => repository = MockExchangeRateRepository());

  final currentRate = CurrentRate(
    fromSymbol: 'USD',
    toSymbol: 'BRL',
    rate: 5.0,
    updatedAt: DateTime(2022, 3, 9),
  );

  blocTest<ExchangeRateCubit, ExchangeRateState>(
    'emits [Loading, Loaded] when the fetch succeeds',
    build: () {
      when(
        () => repository.getCurrentRate(fromSymbol: 'USD'),
      ).thenAnswer((_) async => currentRate);
      return ExchangeRateCubit(repository);
    },
    act: (cubit) => cubit.fetchCurrentRate('USD'),
    expect: () => [
      ExchangeRateLoading(),
      ExchangeRateLoaded(
        current: currentRate,
        last30Days: null,
        isLoadingHistory: false,
      ),
    ],
  );

  blocTest<ExchangeRateCubit, ExchangeRateState>(
    'emits [Loading, Error] when the API fails (e.g. invalid code)',
    build: () {
      when(
        () => repository.getCurrentRate(fromSymbol: 'XXX'),
      ).thenThrow(const ExchangeRateFailure('Código de moeda não encontrado.'));
      return ExchangeRateCubit(repository);
    },
    act: (cubit) => cubit.fetchCurrentRate('XXX'),
    expect: () => [
      ExchangeRateLoading(),
      const ExchangeRateError('Código de moeda não encontrado.'),
    ],
  );
}
