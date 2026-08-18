import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/exchange_rate_failure.dart';
import '../../domain/repositories/exchange_rate_repository.dart';
import 'exchange_rate_state.dart';

class ExchangeRateCubit extends Cubit<ExchangeRateState> {
  final ExchangeRateRepository repository;
  ExchangeRateCubit(this.repository) : super(ExchangeRateInitial());

  Future<void> fetchCurrentRate(String fromSymbol) async {
    emit(ExchangeRateLoading());
    try {
      final current = await repository.getCurrentRate(fromSymbol: fromSymbol);
      emit(
        ExchangeRateLoaded(
          current: current,
          last30Days: null,
          isLoadingHistory: false,
        ),
      );
    } on ExchangeRateFailure catch (e) {
      emit(ExchangeRateError(e.message));
    }
  }

  Future<void> toggleHistory() async {
    final current = state;
    if (current is! ExchangeRateLoaded) return;

    if (current.last30Days != null) {
      emit(current.copyWith());
      return;
    }

    emit(current.copyWith(isLoadingHistory: true));
    try {
      final history = await repository.getLast30Days(
        fromSymbol: current.current.fromSymbol,
      );
      emit(current.copyWith(last30Days: history, isLoadingHistory: false));
    } on ExchangeRateFailure catch (e) {
      emit(ExchangeRateError(e.message));
    }
  }
}
