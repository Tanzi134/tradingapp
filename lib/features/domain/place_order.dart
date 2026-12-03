import '../../../core/money/money.dart';
import './holding.dart';
import './order.dart';

class OrderResult {
  const OrderResult.ok({
    required Money this.balance,
    required Order this.order,
    required Map<String, Holding> this.holdings,
  }) : error = null;

  const OrderResult.failed(String this.error)
      : balance = null,
        order = null,
        holdings = null;

  final Money? balance;
  final Order? order;
  final Map<String, Holding>? holdings;
  final String? error;

  bool get isOk => error == null;
}

/// Returns an error message, or null if valid.
String? validateQty(String text) {
  final qty = int.tryParse(text.trim());
  if (qty == null) return 'Enter a whole number';
  if (qty <= 0) return 'Quantity must be at least 1';
  if (qty > 100000) return 'Quantity too large';
  return null;
}

OrderResult placeOrder({
  required String symbol,
  required OrderType side,
  required String qtyText,
  required Money price, // LTP snapshot at submit time
  required Money balance,
  required Map<String, Holding> holdings,
}) {
  final qtyError = validateQty(qtyText);
  if (qtyError != null) return OrderResult.failed(qtyError);

  final qty = int.parse(qtyText.trim());
  final value = price * qty;
  final held = holdings[symbol];
  final updated = Map<String, Holding>.from(holdings);
  final Money newBalance;

  if (side == OrderType.buy) {
    if (value > balance) {
      return OrderResult.failed(
          'Insufficient balance. Need ${value.format()}, have ${balance.format()}');
    }
    final newQty = (held?.qty ?? 0) + qty;
    final totalCost = (held?.investedValue ?? Money.zero) + value;
    updated[symbol] = Holding(
      symbol: symbol,
      qty: newQty,
      avgPrice: totalCost.devideBy(newQty),
    );
    newBalance = balance - value;
  } else {
    final heldQty = held?.qty ?? 0;
    if (qty > heldQty) {
      return OrderResult.failed('You hold only $heldQty shares of $symbol');
    }
    if (qty == heldQty) {
      updated.remove(symbol);
    } else {
      updated[symbol] = held!.copyWith(qty: heldQty - qty);
    }
    newBalance = balance + value;
  }

  return OrderResult.ok(
    balance: newBalance,
    holdings: updated,
    order: Order(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      symbol: symbol,
      side: side,
      qty: qty,
      price: price,
      time: DateTime.now(),
    ),
  );
}