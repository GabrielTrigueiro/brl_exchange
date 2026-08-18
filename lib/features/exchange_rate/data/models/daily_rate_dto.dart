import '../../domain/entities/daily_rate.dart';

class DailyRateDto {
  final String date;
  final double open;
  final double close;
  final double high;
  final double low;

  DailyRateDto({
    required this.date,
    required this.open,
    required this.close,
    required this.high,
    required this.low,
  });

  factory DailyRateDto.fromJson(Map<String, dynamic> json) => DailyRateDto(
    date: json['date'] as String,
    open: (json['open'] as num).toDouble(),
    close: (json['close'] as num).toDouble(),
    high: (json['high'] as num).toDouble(),
    low: (json['low'] as num).toDouble(),
  );

  DailyRate toEntity() => DailyRate(
    date: DateTime.parse(date),
    open: open,
    close: close,
    high: high,
    low: low,
  );
}
