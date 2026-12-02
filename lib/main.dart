import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'features/domain/presentation/market_provider.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(body: Center(child: TickDebug())),
    );
  }
}

/// Temporary widget to verify the feed works. We replace it with the real screen next.
class TickDebug extends ConsumerWidget {
  const TickDebug({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tcs = ref.watch(marketQuotesProvider);
    return tcs.when(
      data: (quotes) {
        final quote = quotes['TCS'];
        if (quote == null) {
          return const Text('TCS quote unavailable');
        }

        final changeColor = quote.change.isNegative
            ? Colors.red
            : quote.change.isZero
            ? Colors.grey
            : Colors.green;

        return Text(
          'TCS ${quote.ctp.format()}  ${quote.change.format()}  '
          '${quote.changePercent.toStringAsFixed(2)}%',
          style: TextStyle(color: changeColor),
        );
      },
      loading: () => const CircularProgressIndicator(),
      error: (e, _) => Text('Error: $e'),
    );
  }
}
