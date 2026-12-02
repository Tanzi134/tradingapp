import 'quote.dart';

abstract class MarketFeed {
  Stream<Quote> get ticks;

  Map<String, Quote> get quotes;

  void dispose() ;
}