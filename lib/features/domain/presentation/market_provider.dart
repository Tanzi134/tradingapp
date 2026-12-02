import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/mock_marketdata.dart';
import '../quote.dart';

final marketProvider = Provider<MockMarketFeed>((ref) {
  final feed = MockMarketFeed();
  ref.onDispose(feed.dispose);
  return feed;
});


final marketQuotesProvider = StreamProvider<Map<String, Quote>>((ref) async* {
  final feed = ref.watch(marketProvider);
  yield* Stream.value(feed.quotes);     
  yield* feed.ticks.map((_) => feed.quotes);
});