import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/cart_item.dart';
import '../theme/pos_theme.dart';
import '../widgets/pos_button.dart';
import '../widgets/cart_table.dart';
import '../widgets/event_log.dart';

/// Main POS terminal screen.
///
/// 3-column landscape layout for 10" tablet (2560×1600):
///   Left  : Item entry form
///   Center: Cart list + totals
///   Right : Transaction actions + event log
///
/// All button handlers are **stubs** that:
///   1. Print a message to the on-screen Event Log panel.
///   2. Show a SnackBar.
class PosScreen extends StatefulWidget {
  const PosScreen({super.key});

  @override
  State<PosScreen> createState() => _PosScreenState();
}

class _PosScreenState extends State<PosScreen> {
  static const double _taxRate = 0.08; // 8 %

  // ── Controllers ────────────────────────────────────────
  final _nameCtrl = TextEditingController();
  final _qtyCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();
  final _discountCtrl = TextEditingController();
  final _tenderedCtrl = TextEditingController();
  final _logScrollCtrl = ScrollController();

  // ── State ──────────────────────────────────────────────
  final List<CartItem> _cartItems = [];
  final List<String> _logEntries = [];

  double _subtotal = 0.0;
  double _tax = 0.0;
  double _total = 0.0;
  double _change = 0.0;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _qtyCtrl.dispose();
    _priceCtrl.dispose();
    _discountCtrl.dispose();
    _tenderedCtrl.dispose();
    _logScrollCtrl.dispose();
    super.dispose();
  }

  // ── Helpers ────────────────────────────────────────────
  String _ts() => DateFormat('HH:mm:ss').format(DateTime.now());

  void _appendLog(String message) {
    setState(() {
      _logEntries.add('[${_ts()}] $message');
    });
    // Auto-scroll to bottom after frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_logScrollCtrl.hasClients) {
        _logScrollCtrl.animateTo(
          _logScrollCtrl.position.maxScrollExtent,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _snack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), duration: const Duration(seconds: 2)),
    );
  }

  void _refreshTotals() {
    _subtotal = _cartItems.fold(0.0, (sum, item) => sum + item.lineTotal);
    _tax = _subtotal * _taxRate;
    _total = _subtotal + _tax;
  }

  // ────────────────── STUB HANDLERS ─────────────────────

  void _onAddItem() {
    final name = _nameCtrl.text.trim();
    final qty = int.tryParse(_qtyCtrl.text.trim()) ?? 0;
    final price = double.tryParse(_priceCtrl.text.trim()) ?? 0.0;
    final discount = double.tryParse(_discountCtrl.text.trim()) ?? 0.0;

    if (name.isEmpty || qty <= 0 || price <= 0.0) {
      _snack('Please fill Item name, Quantity and Price');
      return;
    }

    final item = CartItem(name: name, quantity: qty, unitPrice: price, discount: discount);
    setState(() {
      _cartItems.add(item);
      _refreshTotals();
    });

    _appendLog('ADD ITEM → $name  qty=$qty  price=\$${price.toStringAsFixed(2)}  disc=$discount%  lineTotal=\$${item.lineTotal.toStringAsFixed(2)}');
    _snack('Added: $name');
  }

  void _onClearFields() {
    _nameCtrl.clear();
    _qtyCtrl.clear();
    _priceCtrl.clear();
    _discountCtrl.clear();
    _tenderedCtrl.clear();
    _appendLog('CLEAR FIELDS tapped – all inputs cleared');
    _snack('Fields cleared');
  }

  void _onVoidLastItem() {
    if (_cartItems.isEmpty) {
      _appendLog('VOID LAST ITEM → cart already empty');
      _snack('Cart is empty');
      return;
    }
    final removed = _cartItems.removeLast();
    setState(() {
      _refreshTotals();
    });
    _appendLog("VOID LAST ITEM → removed '${removed.name}'");
    _snack('Voided: ${removed.name}');
  }

  void _onPayCash() {
    final tendered = double.tryParse(_tenderedCtrl.text.trim()) ?? 0.0;
    final change = tendered - _total;
    setState(() {
      _change = change > 0 ? change : 0.0;
    });
    _appendLog('PAY CASH tapped → tendered=\$${tendered.toStringAsFixed(2)}  total=\$${_total.toStringAsFixed(2)}  change=\$${change.toStringAsFixed(2)}');
    _snack('Cash payment stub – change \$${change.toStringAsFixed(2)}');
  }

  void _onPayCard() {
    _appendLog('PAY CARD tapped → total=\$${_total.toStringAsFixed(2)}  (card reader stub)');
    _snack('Card payment stub');
  }

  void _onPrintReceipt() {
    _appendLog('PRINT RECEIPT tapped → sending to printer (stub)');
    _snack('Print receipt stub');
  }

  void _onNewTransaction() {
    setState(() {
      _cartItems.clear();
      _refreshTotals();
      _change = 0.0;
    });
    _tenderedCtrl.clear();
    _appendLog('NEW TRANSACTION → cart cleared, totals reset');
    _snack('New transaction started');
  }

  void _onCancel() {
    setState(() {
      _cartItems.clear();
      _refreshTotals();
      _change = 0.0;
    });
    _nameCtrl.clear();
    _qtyCtrl.clear();
    _priceCtrl.clear();
    _discountCtrl.clear();
    _tenderedCtrl.clear();
    _appendLog('CANCEL tapped → transaction cancelled, everything reset');
    _snack('Transaction cancelled');
  }

  // ────────────────── BUILD ─────────────────────────────

  @override
  Widget build(BuildContext context) {
    final dateStr = DateFormat('dd MMM yyyy  hh:mm a').format(DateTime.now());

    return Scaffold(
      body: Column(
        children: [
          // ═══════════ TOP HEADER BAR ═══════════
          Container(
            color: PosColors.primary,
            padding: const EdgeInsets.symmetric(horizontal: PosDimens.padding, vertical: 12),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'Point of Sale Terminal',
                    style: TextStyle(
                      fontSize: PosDimens.headerText,
                      fontWeight: FontWeight.bold,
                      color: PosColors.textOnPrimary,
                    ),
                  ),
                ),
                Text(
                  dateStr,
                  style: const TextStyle(
                    fontSize: PosDimens.bodyText,
                    color: PosColors.textOnPrimary,
                  ),
                ),
              ],
            ),
          ),

          // ═══════════ MAIN 3-COLUMN BODY ═══════════
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(PosDimens.padding),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // ─────────── LEFT PANEL: Item Entry ───────────
                  Expanded(flex: 25, child: _buildLeftPanel()),
                  const SizedBox(width: 12),

                  // ─────────── CENTER PANEL: Cart ───────────
                  Expanded(flex: 40, child: _buildCenterPanel()),
                  const SizedBox(width: 12),

                  // ─────────── RIGHT PANEL: Transaction ───────────
                  Expanded(flex: 35, child: _buildRightPanel()),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─────────── LEFT PANEL ───────────
  Widget _buildLeftPanel() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Add Item',
              style: TextStyle(
                fontSize: PosDimens.sectionTitle,
                fontWeight: FontWeight.bold,
                color: PosColors.primary,
              ),
            ),
            const SizedBox(height: 16),

            // Item name
            TextField(
              controller: _nameCtrl,
              style: const TextStyle(fontSize: PosDimens.inputText),
              decoration: const InputDecoration(labelText: 'Item name'),
            ),
            const SizedBox(height: 12),

            // Quantity
            TextField(
              controller: _qtyCtrl,
              keyboardType: TextInputType.number,
              style: const TextStyle(fontSize: PosDimens.inputText),
              decoration: const InputDecoration(labelText: 'Quantity'),
            ),
            const SizedBox(height: 12),

            // Unit price
            TextField(
              controller: _priceCtrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              style: const TextStyle(fontSize: PosDimens.inputText),
              decoration: const InputDecoration(labelText: 'Unit price'),
            ),
            const SizedBox(height: 12),

            // Discount %
            TextField(
              controller: _discountCtrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              style: const TextStyle(fontSize: PosDimens.inputText),
              decoration: const InputDecoration(labelText: 'Discount %'),
            ),
            const SizedBox(height: 20),

            // Buttons
            PosButton.green(
              label: 'Add to Cart',
              icon: Icons.add_circle_outline,
              onPressed: _onAddItem,
            ),
            const SizedBox(height: 10),
            PosButton.outlined(label: 'Clear Fields', onPressed: _onClearFields),
            const SizedBox(height: 10),
            PosButton.orange(
              label: 'Void Last Item',
              icon: Icons.remove_circle_outline,
              onPressed: _onVoidLastItem,
            ),

            const Spacer(),
          ],
        ),
      ),
    );
  }

  // ─────────── CENTER PANEL ───────────
  Widget _buildCenterPanel() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Cart',
              style: TextStyle(
                fontSize: PosDimens.sectionTitle,
                fontWeight: FontWeight.bold,
                color: PosColors.primary,
              ),
            ),
            const SizedBox(height: 8),

            // Cart table (headers + list)
            Expanded(child: CartTable(items: _cartItems)),

            const Divider(color: PosColors.divider),
            const SizedBox(height: 8),

            // ── Totals ──
            _totalRow('Subtotal:', '\$${_subtotal.toStringAsFixed(2)}', style: _bodyStyle),
            const SizedBox(height: 4),
            _totalRow('Tax (8%):', '\$${_tax.toStringAsFixed(2)}', style: _bodyStyle),
            const SizedBox(height: 6),
            Container(height: 2, color: PosColors.primary),
            const SizedBox(height: 6),
            _totalRow(
              'Total:',
              '\$${_total.toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: PosDimens.totalText,
                fontWeight: FontWeight.bold,
                color: PosColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  TextStyle get _bodyStyle => const TextStyle(
        fontSize: PosDimens.bodyText,
        color: PosColors.textSecondary,
      );

  Widget _totalRow(String label, String value, {required TextStyle style}) {
    return Row(
      children: [
        Expanded(child: Text(label, style: style)),
        Text(value, style: style.copyWith(color: style.color ?? PosColors.textPrimary)),
      ],
    );
  }

  // ─────────── RIGHT PANEL ───────────
  Widget _buildRightPanel() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Transaction',
              style: TextStyle(
                fontSize: PosDimens.sectionTitle,
                fontWeight: FontWeight.bold,
                color: PosColors.primary,
              ),
            ),
            const SizedBox(height: 12),

            // Amount tendered
            TextField(
              controller: _tenderedCtrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              style: const TextStyle(fontSize: PosDimens.inputText),
              decoration: const InputDecoration(labelText: 'Amount tendered'),
            ),
            const SizedBox(height: 8),

            // Change display
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Change:',
                      style: TextStyle(
                        fontSize: PosDimens.totalText,
                        fontWeight: FontWeight.bold,
                        color: PosColors.accent,
                      ),
                    ),
                  ),
                  Text(
                    '\$${_change.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: PosDimens.totalText,
                      fontWeight: FontWeight.bold,
                      color: PosColors.accent,
                    ),
                  ),
                ],
              ),
            ),

            // Action buttons — 2-column grid
            Row(
              children: [
                Expanded(
                  child: PosButton.green(
                    label: 'Pay (Cash)',
                    icon: Icons.attach_money,
                    onPressed: _onPayCash,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: PosButton.blue(
                    label: 'Pay (Card)',
                    icon: Icons.credit_card,
                    onPressed: _onPayCard,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: PosButton.teal(
                    label: 'Print Receipt',
                    icon: Icons.print,
                    onPressed: _onPrintReceipt,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: PosButton.grey(
                    label: 'New Transaction',
                    icon: Icons.refresh,
                    onPressed: _onNewTransaction,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            PosButton.red(
              label: 'Cancel',
              icon: Icons.cancel,
              onPressed: _onCancel,
            ),
            const SizedBox(height: 16),

            // Event Log
            const Text(
              'Event Log',
              style: TextStyle(
                fontSize: PosDimens.cartText,
                fontWeight: FontWeight.bold,
                color: PosColors.textSecondary,
              ),
            ),
            const SizedBox(height: 4),
            Expanded(
              child: EventLog(entries: _logEntries, scrollController: _logScrollCtrl),
            ),
          ],
        ),
      ),
    );
  }
}
