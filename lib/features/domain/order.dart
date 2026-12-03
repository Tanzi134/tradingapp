import '../../core/money/money.dart';

enum OrderType {buy, sell}

class Order {
  const Order({required this.id, required this.symbol, required this.side, required this.qty, required this.price, required this.time
  });

  final String id;
  final String symbol;
  final OrderType side;
  final int qty;
  final Money price;
  final DateTime time;

  Money get value => price * qty;

  factory Order.fromJson(Map<String, dynamic> json) => Order(
    id: json['id'] as String,
    symbol: json['symbol'] as String,
    side: OrderType.values.firstWhere((e) => e.name == json['side']),
    qty: json['qty'] as int,
    price: Money(json['price'] as int),
    time: DateTime.parse(json['time'] as String),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'symbol': symbol,
    'side': side.name,
    'qty': qty,
    'price': price.paise,
    'time': time.toIso8601String(),
  };

}