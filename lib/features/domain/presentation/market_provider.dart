import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/mock_marketdata.dart';
import '../quote.dart';
import '../../../core/money/constant/feed_config.dart';

final marketProvider = Provider<MockMarketFeed>((ref) {
  final feed = MockMarketFeed(tickInterval: TickInterval);
  ref.onDispose(feed.dispose);
  return feed;
});


final marketQuotesProvider = StreamProvider.family<Quote, String>((ref, symbol) async* {
  final feed = ref.watch(marketProvider);
  yield feed.quotes[symbol]!;
  yield* feed.ticks.where((q) => q.symbol == symbol);
});