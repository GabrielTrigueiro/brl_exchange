import 'package:equatable/equatable.dart';

class DailyRate extends Equatable {
  final DateTime date;
  final double open;
  final double close;
  final double high;
  final double low;
  final double? closeDiffPercent;

  const DailyRate({
    required this.date,
    required this.open,
    required this.close,
    required this.high,
    required this.low,
    this.closeDiffPercent,
  });

  DailyRate copyWithDiff(double? diff) => DailyRate(
    date: date,
    open: open,
    close: close,
    high: high,
    low: low,
    closeDiffPercent: diff,
  );

  @override
  List<Object?> get props => [date, open, close, high, low, closeDiffPercent];
}
