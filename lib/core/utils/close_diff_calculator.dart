import '../../features/exchange_rate/domain/entities/daily_rate.dart';

// Calculates the percentage difference between the closing prices of consecutive daily rates and attaches it to each DailyRate entity
List<DailyRate> attachCloseDiff(List<DailyRate> sortedDescByDate) {
  // Create a new list to hold the DailyRate entities with the calculated differences
  final result = <DailyRate>[];

  for (var i = 0; i < sortedDescByDate.length; i++) {
    // Get the current DailyRate and the previous one (if it exists)
    final current = sortedDescByDate[i];

    // Calculate the percentage difference in closing prices between the current and previous DailyRate
    final previous = i + 1 < sortedDescByDate.length ? sortedDescByDate[i + 1] : null;

    // If there is no previous DailyRate, the difference is null; otherwise, calculate the percentage difference
    final diff = previous == null
        ? null
        : ((current.close - previous.close) / previous.close) * 100;

    // Create a new DailyRate entity with the calculated difference and add it to the result list
    result.add(current.copyWithDiff(diff));
  }
  return result;
}