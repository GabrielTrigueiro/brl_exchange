import 'package:equatable/equatable.dart';

class CurrentRate extends Equatable {
  final String fromSymbol;
  final String toSymbol;
  final double rate;
  final DateTime updatedAt;

  const CurrentRate({
    required this.fromSymbol,
    required this.toSymbol,
    required this.rate,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [fromSymbol, toSymbol, rate, updatedAt];
}
