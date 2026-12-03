import '../../core/money/money.dart';

class Holding {
  const Holding({
    required this.symbol,
    required this.qty,
    required this.avgPrice,
  });

  final String symbol;
  final int qty;
  final Money avgPrice;

  Holding copyWith({String? symbol, int? qty, Money? avgPrice}) => Holding(
        symbol: symbol ?? this.symbol,
        qty: qty ?? this.qty,
        avgPrice: avgPrice ?? this.avgPrice,
      );

  Money get investedValue => avgPrice * qty;

  factory Holding.fromJson(Map<String, dynamic> json) => Holding(
        symbol: json['symbol'] as String,
        qty: json['qty'] as int,
        avgPrice: Money.fromJson(json['avgPrice'] as int),
      );

  Map<String, dynamic> toJson() => {
        'symbol': symbol,
        'qty': qty,
        'avgPrice': avgPrice.toJson(),
      };
}