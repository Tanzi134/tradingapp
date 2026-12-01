import '../../core/money/money.dart';

class Quote {
  const Quote({required this.symbol, required this.ctp, required this.fulldayprice});

  final String symbol;

  final Money ctp;

  final Money fulldayprice;

  Money get change => ctp - fulldayprice; 

  double get changePercent => change.parcentOf(fulldayprice);

  bool get isUp => change > fulldayprice;
  bool get isDown => change < fulldayprice;

}