import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../controllers/product_controller.dart';
import '../../controllers/returns_controller.dart';
import '../../controllers/sales_controller.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../models/sale.dart';
import '../../models/sale_item.dart';
import '../widgets/money_text.dart';

class ReturnsScreen extends StatelessWidget {
  const ReturnsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final salesController = context.watch<SalesController>();
    final returnsController = context.watch<ReturnsController>();
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.returnsTitle),
        actions: [
          IconButton(
            tooltip: l10n.returnsRefreshTooltip,
            onPressed: () {
              context.read<SalesController>().loadSales();
              context.read<ReturnsController>().loadReturns();
            },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 900;
            final salesPanel = _ReturnableSales(sales: salesController.sales);
            final historyPanel = _ReturnHistory(controller: returnsController);

            return Padding(
              padding: const EdgeInsets.all(16),
              child: wide
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(flex: 2, child: salesPanel),
                        const SizedBox(width: 16),
                        Expanded(child: historyPanel),
                      ],
                    )
                  : ListView(
                      children: [
                        SizedBox(height: 520, child: salesPanel),
                        const SizedBox(height: 16),
                        SizedBox(height: 420, child: historyPanel),
                      ],
                    ),
            );
          },
        ),
      ),
    );
  }
}

class _ReturnableSales extends StatelessWidget {
  const _ReturnableSales({required this.sales});

  final List<Sale> sales;

  @override
  Widget build(BuildContext context) {
    if (sales.isEmpty) {
      return Card(
        child: Center(
          child: Text(AppLocalizations.of(context).returnsNoSalesAvailable),
        ),
      );
    }

    return Card(
      child: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: sales.length,
        separatorBuilder: (context, index) => const Divider(height: 16),
        itemBuilder: (context, index) => _SaleReturnCard(sale: sales[index]),
      ),
    );
  }
}

class _SaleReturnCard extends StatelessWidget {
  const _SaleReturnCard({required this.sale});

  final Sale sale;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final date = DateFormat('MMM d, h:mm a').format(sale.createdAt);

    return ExpansionTile(
      title: Text(l10n.returnsSaleNumber(sale.id ?? 0)),
      subtitle: Text(l10n.returnsDatePaymentMethod(date, sale.paymentMethod)),
      trailing: MoneyText(sale.total),
      children: [
        for (final item in sale.items)
          ListTile(
            title: Text(item.productName),
            subtitle: Text(
              l10n.returnsAvailableCount(
                item.returnableQuantity,
                item.quantity,
              ),
            ),
            trailing: FilledButton.tonalIcon(
              onPressed: item.returnableQuantity <= 0
                  ? null
                  : () => _showReturnDialog(context, sale, item),
              icon: const Icon(Icons.assignment_return),
              label: Text(l10n.returnsReturnButton),
            ),
          ),
      ],
    );
  }

  Future<void> _showReturnDialog(
    BuildContext context,
    Sale sale,
    SaleItem item,
  ) async {
    final l10n = AppLocalizations.of(context);
    // This default reason is also the value stored to the database when
    // the reason field is left blank, so it stays a fixed English string
    // (matching ReturnsController's stored data) rather than the
    // localized display label, to keep saved records consistent
    // regardless of which language was active when the return was made.
    const defaultReason = 'Customer return';
    final quantityController = TextEditingController(text: '1');
    final reasonController = TextEditingController(
      text: l10n.returnsReasonDefault,
    );

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(l10n.returnsDialogTitle(item.productName)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: quantityController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: l10n.returnsQuantityLabel,
                  helperText: l10n.returnsMaxHelper(item.returnableQuantity),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: reasonController,
                decoration: InputDecoration(labelText: l10n.returnsReasonLabel),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(l10n.returnsConfirmButton),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !context.mounted) return;

    final quantity = int.tryParse(quantityController.text) ?? 0;
    if (quantity <= 0 || quantity > item.returnableQuantity) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.returnsInvalidQuantity)),
      );
      return;
    }

    await context.read<ReturnsController>().createReturn(
      sale: sale,
      item: item,
      quantity: quantity,
      reason: reasonController.text.trim().isEmpty
          ? defaultReason
          : reasonController.text.trim(),
      productController: context.read<ProductController>(),
      salesController: context.read<SalesController>(),
    );

    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.returnsRecordedSuccess)),
    );
  }
}

class _ReturnHistory extends StatelessWidget {
  const _ReturnHistory({required this.controller});

  final ReturnsController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    if (controller.isLoading) {
      return const Card(child: Center(child: CircularProgressIndicator()));
    }

    if (controller.returns.isEmpty) {
      return Card(child: Center(child: Text(l10n.returnsNoReturnsYet)));
    }

    return Card(
      child: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: controller.returns.length,
        separatorBuilder: (context, index) => const Divider(height: 16),
        itemBuilder: (context, index) {
          final record = controller.returns[index];
          final date = DateFormat('MMM d, h:mm a').format(record.createdAt);
          return ListTile(
            leading: const Icon(Icons.assignment_return_outlined),
            title: Text(
              l10n.returnsHistoryItemTitle(record.quantity, record.productName),
            ),
            subtitle: Text(
              l10n.returnsHistoryItemSubtitle(
                record.saleId,
                date,
                record.reason,
              ),
            ),
            trailing: MoneyText(record.refundAmount),
          );
        },
      ),
    );
  }
}
