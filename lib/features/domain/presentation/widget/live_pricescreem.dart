import 'package:flutter/material.dart';
import '../../../../core/money/constant/stock.dart' ;
import 'quote_row.dart';

class LivePriceScreen extends StatelessWidget{
  const LivePriceScreen({super.key});

  @override 
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Live Prices')),
      body: ListView.separated(
        itemCount: allStocks.length,
        separatorBuilder: (_, _) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final stock = allStocks[index];
          return QuoteRow(
            key: ValueKey(stock.symbol),
            symbol: stock.symbol,
          );
        },
      ),
    );
  }
}