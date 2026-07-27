import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../controllers/cart_controller.dart';
import '../../controllers/product_controller.dart';
import '../../controllers/sales_controller.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../models/cart_item.dart';
import 'money_text.dart';

class CartPanel extends StatefulWidget {
  const CartPanel({super.key, this.scrollController, this.onCheckoutComplete});

  /// Passed in when CartPanel is hosted inside a [DraggableScrollableSheet]
  /// so dragging the sheet and scrolling the cart contents share one
  /// controller instead of competing with each other. Null (the default)
  /// is correct for the inline desktop/web side panel, which doesn't sit
  /// inside a draggable sheet.
  final ScrollController? scrollController;

  /// Called after a successful checkout, e.g. so the host can close the
  /// bottom sheet. Receives the new sale id.
  final ValueChanged<int>? onCheckoutComplete;

  @override
  State<CartPanel> createState() => _CartPanelState();
}

class _CartPanelState extends State<CartPanel> {
  String _paymentMethod = 'Cash';

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartController>();
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ── Header ──────────────────────────────────────────────────
            Row(
              children: [
                Icon(Icons.point_of_sale, color: theme.colorScheme.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.cartTitle,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: l10n.cartClearTooltip,
                  onPressed: cart.isEmpty ? null : cart.clear,
                  icon: const Icon(Icons.delete_outline),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // ── Items list ───────────────────────────────────────────────
            // Expanded so it fills the leftover space between the header
            // and the totals/checkout section.  The inner ListView
            // scrolls when items overflow the available height.
            Expanded(
              child: cart.isEmpty
                  ? const _EmptyCart()
                  : ListView.separated(
                      // scrollController drives the DraggableScrollableSheet
                      // on mobile; null on desktop/web (ignored safely).
                      controller: widget.scrollController,
                      itemCount: cart.items.length,
                      separatorBuilder: (_, __) => const Divider(height: 16),
                      itemBuilder: (_, i) => _CartRow(item: cart.items[i]),
                    ),
            ),

            // ── Totals + checkout ────────────────────────────────────────
            const Divider(height: 28),
            _TotalRow(label: l10n.cartSubtotal, amount: cart.subtotal),
            const SizedBox(height: 8),
            _TotalRow(label: l10n.cartTax, amount: cart.tax),
            const SizedBox(height: 8),
            _TotalRow(label: l10n.cartProfit, amount: cart.profit),
            const SizedBox(height: 10),
            _TotalRow(label: l10n.cartTotal, amount: cart.total, isTotal: true),
            const SizedBox(height: 14),
            SegmentedButton<String>(
              segments: [
                ButtonSegment(
                  value: 'Cash',
                  icon: const Icon(Icons.payments),
                  label: Text(l10n.cartCash),
                ),
                ButtonSegment(
                  value: 'Card',
                  icon: const Icon(Icons.credit_card),
                  label: Text(l10n.cartCard),
                ),
              ],
              selected: {_paymentMethod},
              onSelectionChanged: (selection) {
                setState(() => _paymentMethod = selection.first);
              },
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: cart.isEmpty || cart.isCheckingOut
                  ? null
                  : () => _checkout(context),
              icon: cart.isCheckingOut
                  ? const SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.receipt_long),
              label: Text(l10n.cartCheckoutButton),
              style: FilledButton.styleFrom(
                foregroundColor: theme.brightness == Brightness.dark
                    ? Colors.white
                    : null,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _checkout(BuildContext context) async {
    final cart = context.read<CartController>();
    final saleId = await cart.checkout(
      paymentMethod: _paymentMethod,
      productController: context.read<ProductController>(),
      salesController: context.read<SalesController>(),
    );

    if (!context.mounted || saleId == null) return;

    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.cartSaleSaved(saleId))));

    widget.onCheckoutComplete?.call(saleId);
  }
}

class _CartRow extends StatelessWidget {
  const _CartRow({required this.item});

  final CartItem item;

  @override
  Widget build(BuildContext context) {
    final cart = context.read<CartController>();
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        // Below this width there isn't enough room for name + stepper +
        // price all on one line without overflowing, so stack the
        // quantity stepper and price onto a second row instead.
        final compact = constraints.maxWidth < 340;

        final nameAndCost = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              item.product.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              l10n.cartLineCostProfit(
                moneyFormatterFor(context).format(item.product.cost),
                moneyFormatterFor(context).format(item.product.profit),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall,
            ),
          ],
        );

        final stepper = Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              tooltip: l10n.cartDecreaseQtyTooltip,
              onPressed: () => cart.decrease(item.product),
              icon: const Icon(Icons.remove_circle_outline),
              visualDensity: VisualDensity.compact,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
            ),
            SizedBox(
              width: 28,
              child: Text(
                '${item.quantity}',
                textAlign: TextAlign.center,
                style: theme.textTheme.titleMedium,
              ),
            ),
            IconButton(
              tooltip: l10n.cartIncreaseQtyTooltip,
              onPressed: item.quantity >= item.product.stock
                  ? null
                  : () => cart.addProduct(item.product),
              icon: const Icon(Icons.add_circle_outline),
              visualDensity: VisualDensity.compact,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
            ),
          ],
        );

        final price = MoneyText(
          item.lineTotal,
          textAlign: TextAlign.end,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        );

        if (compact) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              nameAndCost,
              const SizedBox(height: 4),
              Row(children: [stepper, const Spacer(), price]),
            ],
          );
        }

        return Row(
          children: [
            Expanded(child: nameAndCost),
            stepper,
            SizedBox(width: 70, child: price),
          ],
        );
      },
    );
  }
}

class _TotalRow extends StatelessWidget {
  const _TotalRow({
    required this.label,
    required this.amount,
    this.isTotal = false,
  });

  final String label;
  final double amount;
  final bool isTotal;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = isTotal
        ? theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)
        : theme.textTheme.bodyLarge;

    return Row(
      children: [
        Expanded(
          child: Text(label, style: style, overflow: TextOverflow.ellipsis),
        ),
        const SizedBox(width: 8),
        MoneyText(amount, style: style),
      ],
    );
  }
}

class _EmptyCart extends StatelessWidget {
  const _EmptyCart();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.shopping_cart_outlined,
              size: 45,
              color: theme.disabledColor,
            ),
            const SizedBox(height: 8),
            Text(l10n.cartEmpty, style: theme.textTheme.titleMedium),
          ],
        ),
      ),
    );
  }
}
