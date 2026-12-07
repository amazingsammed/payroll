import 'package:flutter/material.dart';

import '../utils/money.dart';

/// A label/amount row used in the sales and purchase summary panels. The amount
/// is formatted with [money].
class SummaryRow extends StatelessWidget {
  final String label;
  final double amount;
  final bool isBold;
  final bool big;
  final bool muted;

  const SummaryRow(
    this.label,
    this.amount, {
    super.key,
    this.isBold = false,
    this.big = false,
    this.muted = false,
  });

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontSize: big ? 17 : 13,
      fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
      color: muted ? Colors.grey.shade600 : Colors.black87,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: style),
          Text(money(amount), style: style),
        ],
      ),
    );
  }
}
