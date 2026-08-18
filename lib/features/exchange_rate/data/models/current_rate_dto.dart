import '../../domain/entities/current_rate.dart';

class CurrentRateDto {
  final String fromSymbol;
  final String toSymbol;
  final double rate;
  final String date;

  CurrentRateDto({
    required this.fromSymbol,
    required this.toSymbol,
    required this.rate,
    required this.date,
  });

  factory CurrentRateDto.fromJson(Map<String, dynamic> json) => CurrentRateDto(
    fromSymbol: json['fromSymbol'] as String,
    toSymbol: json['toSymbol'] as String,
    rate: (json['exchangeRate'] as num).toDouble(),
    date: json['lastUpdatedAt'] as String,
  );

  CurrentRate toEntity() => CurrentRate(
    fromSymbol: fromSymbol,
    toSymbol: toSymbol,
    rate: rate,
    updatedAt: DateTime.parse(date),
  );
}
