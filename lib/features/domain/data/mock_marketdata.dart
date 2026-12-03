import 'dart:async';
import 'dart:math';

import '../../../core/money/constant/stock.dart';
import '../../../core/money/money.dart';
import '../market.dart';
import '../quote.dart';
import '../../../core/money/constant/feed_config.dart';

class MockMarketFeed implements MarketFeed {
  MockMarketFeed({this.tickInterval = TickInterval}) {
    for (final s in allStocks){
      _quotes[s.symbol] = Quote(symbol: s.symbol , ctp: s.startingprice, fulldayprice: s.startingprice);
      }
      _timer = Timer.periodic(tickInterval, (_) => _tick());
  }
  final Duration tickInterval;
  final _random = Random();
  final _quotes = <String, Quote>{};
  final _controller = StreamController<Quote>.broadcast();
  late final Timer _timer;

  @override
  Stream<Quote> get ticks => _controller.stream;

  @override
  Map<String, Quote> get quotes => Map.unmodifiable(_quotes);

  void _tick() {
    final stock = allStocks[_random.nextInt(allStocks.length)];
    final old= _quotes[stock.symbol]!;
    final bps = _random.nextInt(61) - 30;
    var delta = old.ctp.paise * bps ~/ 10000;
    if (delta == 0) delta = bps.sign;

    final newpaise = max(100, old.ctp.paise + delta);

    final updated = Quote(symbol: old.symbol, ctp: Money(newpaise), fulldayprice: old.fulldayprice);
    _quotes[stock.symbol] = updated;
    _controller.add(updated);
  }

  @override
  void dispose() {
    _timer.cancel();
    _controller.close();
  }
}