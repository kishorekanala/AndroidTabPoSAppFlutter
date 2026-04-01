import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../theme/pos_theme.dart';

/// The cart list with column headers — mirrors center panel of Android layout.
class CartTable extends StatelessWidget {
  final List<CartItem> items;

  const CartTable({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // ── Column headers ──
        Container(
          color: PosColors.cartHeaderBg,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          child: const Row(
            children: [
              Expanded(flex: 4, child: Text('ITEM', style: TextStyle(fontWeight: FontWeight.bold, fontSize: PosDimens.cartText, color: PosColors.textPrimary))),
              Expanded(flex: 2, child: Text('QTY', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold, fontSize: PosDimens.cartText, color: PosColors.textPrimary))),
              Expanded(flex: 2, child: Text('PRICE', textAlign: TextAlign.end, style: TextStyle(fontWeight: FontWeight.bold, fontSize: PosDimens.cartText, color: PosColors.textPrimary))),
              Expanded(flex: 3, child: Text('TOTAL', textAlign: TextAlign.end, style: TextStyle(fontWeight: FontWeight.bold, fontSize: PosDimens.cartText, color: PosColors.textPrimary))),
            ],
          ),
        ),
        const Divider(height: 1, color: PosColors.divider),

        // ── Cart rows or empty state ──
        Expanded(
          child: items.isEmpty
              ? const Center(
                  child: Text(
                    'No items in cart',
                    style: TextStyle(fontSize: PosDimens.bodyText, color: PosColors.textSecondary),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return Container(
                      color: index.isOdd ? PosColors.cartRowAlt : Colors.transparent,
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 4,
                            child: Text(
                              item.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: PosDimens.cartText, color: PosColors.textPrimary),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Text(
                              item.quantity.toString(),
                              textAlign: TextAlign.center,
                              style: const TextStyle(fontSize: PosDimens.cartText, color: PosColors.textPrimary),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Text(
                              '\$${item.unitPrice.toStringAsFixed(2)}',
                              textAlign: TextAlign.end,
                              style: const TextStyle(fontSize: PosDimens.cartText, color: PosColors.textPrimary),
                            ),
                          ),
                          Expanded(
                            flex: 3,
                            child: Text(
                              '\$${item.lineTotal.toStringAsFixed(2)}',
                              textAlign: TextAlign.end,
                              style: const TextStyle(fontSize: PosDimens.cartText, fontWeight: FontWeight.bold, color: PosColors.textPrimary),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
