import '../../core/money/money.dart';

class Quote {
  const Quote({required this.symbol, required this.ctp, required this.fulldayprice});

  final String symbol;

  final Money ctp;

  final Money fulldayprice;

  Money get change => ctp - fulldayprice; 

  double get changePercent => change.parcentOf(fulldayprice);

  bool get isUp => ctp > fulldayprice;
  bool get isDown => ctp < fulldayprice;

  String get changeText {
    final sign =  change.paise > 0 ? '+': '';
    return '$sign${change.format(withSymbol : false)}';
  }

  String  get chnagePercentText {
    final sign  = changePercent > 0 ? '+' : '';
    return '$sign${changePercent.toStringAsFixed(2)}';
  }

}