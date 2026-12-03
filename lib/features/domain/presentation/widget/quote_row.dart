import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/quote.dart';
import '../../presentation/market_provider.dart';

const _green = Color(0xFF00FF00);
const _red = Color(0xFFFF0000);

class QuoteRow extends ConsumerStatefulWidget {
  const QuoteRow({super.key, required this.symbol, this.onTap});

  final String symbol;
  final VoidCallback? onTap;

  @override
  ConsumerState<QuoteRow> createState() => _QuoteRowState();
}

class _QuoteRowState extends ConsumerState<QuoteRow>
    with SingleTickerProviderStateMixin {
  late final AnimationController _flashController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 300),
  );
  Color? _flashColor = Colors.transparent;

  @override
  void initState() {
    super.initState();
    ref.listenManual<AsyncValue<Quote>>(marketQuotesProvider(widget.symbol), (
      previous,
      next,
    ) {
      if (!next.hasValue) return;

      final now = next.value;
      final old = previous?.value;
      if (old == null || now == null || old.ctp == now.ctp) return;

      _flashColor = now.ctp > old.ctp ? _green : _red;
      _flashController.forward(from: 0);
    });
    _flashController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() => _flashColor = Colors.transparent);
      }
    });
  }

  @override
  void dispose() {
    _flashController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final quote = ref.watch(marketQuotesProvider(widget.symbol));

    return quote.when(
      data: (value) => AnimatedBuilder(
        animation: _flashController,
        builder: (context, child) {
          return Container(color: _flashColor, child: child);
        },
        child: ListTile(
          title: Text(widget.symbol),
          // trailing: Text(value.ctp.format()),
          onTap: widget.onTap,
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.end,
            children:[
              Text(value.ctp.format()),
              Text(value.changeText, style : TextStyle(color : value.isUp ? _green : _red) ),
              Text(value.chnagePercentText, style: TextStyle(color: value.isUp ? _green : _red)),
            ]
          ),
        ),
      ),
      loading: () => const ListTile(title: Text('Loading...')),
      error: (error, stackTrace) =>
          ListTile(title: Text(widget.symbol), subtitle: Text('Error: $error')),
    );
  }
}
