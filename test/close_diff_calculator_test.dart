// test/close_diff_calculator_test.dart
import 'package:brl_exchange/core/utils/close_diff_calculator.dart';
import 'package:brl_exchange/features/exchange_rate/domain/entities/daily_rate.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('calculates the percentage diff against the previous day', () {
    final days = [
      DailyRate(
        date: DateTime(2022, 3, 9),
        open: 5.06,
        close: 5.10,
        high: 5.2,
        low: 5.0,
      ),
      DailyRate(
        date: DateTime(2022, 3, 8),
        open: 5.06,
        close: 5.00,
        high: 5.2,
        low: 5.0,
      ),
    ];

    final result = attachCloseDiff(days);

    expect(
      result[0].closeDiffPercent,
      closeTo(2.0, 0.01),
    ); // (5.10-5.00)/5.00*100
    expect(result[1].closeDiffPercent, isNull); // no previous day in the list
  });
}
