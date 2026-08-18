import 'package:equatable/equatable.dart';
import '../../domain/entities/current_rate.dart';
import '../../domain/entities/daily_rate.dart';

// Base class for all states in the exchange rate cubit
sealed class ExchangeRateState extends Equatable {
  const ExchangeRateState();
  @override
  List<Object?> get props => [];
}

class ExchangeRateInitial extends ExchangeRateState {}

class ExchangeRateLoading extends ExchangeRateState {}

class ExchangeRateLoaded extends ExchangeRateState {
  final CurrentRate current;
  final List<DailyRate>? last30Days;
  final bool isLoadingHistory;

  const ExchangeRateLoaded({
    required this.current,
    required this.last30Days,
    required this.isLoadingHistory,
  });

  ExchangeRateLoaded copyWith({
    CurrentRate? current,
    List<DailyRate>? last30Days,
    bool? isLoadingHistory,
  }) {
    return ExchangeRateLoaded(
      current: current ?? this.current,
      last30Days: last30Days,
      isLoadingHistory: isLoadingHistory ?? this.isLoadingHistory,
    );
  }

  @override
  List<Object?> get props => [current, last30Days, isLoadingHistory];
}

class ExchangeRateError extends ExchangeRateState {
  final String message;
  const ExchangeRateError(this.message);

  @override
  List<Object?> get props => [message];
}
