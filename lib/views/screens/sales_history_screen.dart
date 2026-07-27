import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../controllers/sales_controller.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../models/sale.dart';
import '../widgets/money_text.dart';

class SalesHistoryScreen extends StatelessWidget {
  const SalesHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<SalesController>();
    final l10n = AppLocalizations.of(context);
    final days = controller.salesByDay.entries.toList()
      ..sort((a, b) => b.key.compareTo(a.key));

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.salesHistoryTitle),
        actions: [
          IconButton(
            tooltip: l10n.salesHistoryRefreshTooltip,
            onPressed: controller.loadSales,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: controller.isLoading
            ? const Center(child: CircularProgressIndicator())
            : days.isEmpty
            ? Center(child: Text(l10n.salesHistoryNoSales))
            : ListView.separated(
                itemCount: days.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  return _DayCard(
                    day: days[index].key,
                    sales: days[index].value,
                  );
                },
              ),
      ),
    );
  }
}

class _DayCard extends StatelessWidget {
  const _DayCard({required this.day, required this.sales});

  final DateTime day;
  final List<Sale> sales;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final revenue = sales.fold(0.0, (total, sale) => total + sale.total);
    final tax = sales.fold(0.0, (total, sale) => total + sale.tax);
    final profit = sales.fold(0.0, (total, sale) => total + sale.profit);

    return Card(
      child: ExpansionTile(
        leading: CircleAvatar(
          backgroundColor: theme.colorScheme.primaryContainer,
          child: Icon(
            Icons.calendar_month,
            color: theme.colorScheme.onPrimaryContainer,
          ),
        ),
        title: Text(
          DateFormat('EEEE, MMM d, yyyy').format(day),
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        subtitle: Text(l10n.salesHistoryCheckoutCount(sales.length)),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            MoneyText(revenue),
            Text(
              l10n.salesHistoryProfitLabel(
                moneyFormatterFor(context).format(profit),
              ),
            ),
          ],
        ),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.salesHistoryTaxLabel(
                          moneyFormatterFor(context).format(tax),
                        ),
                      ),
                    ),
                    Text(
                      l10n.salesHistoryProfitLabel(
                        moneyFormatterFor(context).format(profit),
                      ),
                    ),
                  ],
                ),
                const Divider(height: 24),
                for (final sale in sales) _SaleCard(sale: sale),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SaleCard extends StatelessWidget {
  const _SaleCard({required this.sale});

  final Sale sale;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final date = DateFormat('h:mm a').format(sale.createdAt);

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border.all(color: theme.dividerColor),
          borderRadius: BorderRadius.circular(8),
        ),
        child: ExpansionTile(
          title: Text(l10n.salesHistorySaleNumberDate(sale.id ?? 0, date)),
          subtitle: Text(
            l10n.salesHistorySaleSubtitle(
              sale.paymentMethod,
              moneyFormatterFor(context).format(sale.tax),
              moneyFormatterFor(context).format(sale.profit),
            ),
          ),
          trailing: MoneyText(
            sale.total,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Column(
                children: [
                  for (final item in sale.items)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              l10n.salesHistoryItemQuantityName(
                                item.quantity,
                                item.productName,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Text(
                            l10n.salesHistoryProfitLabel(
                              moneyFormatterFor(context).format(item.lineProfit),
                            ),
                          ),
                          const SizedBox(width: 16),
                          MoneyText(item.lineTotal),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
