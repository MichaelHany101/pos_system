import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../controllers/cart_controller.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../models/product.dart';
import 'money_text.dart';

class ProductTile extends StatelessWidget {
  const ProductTile({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final available = product.stock > 0;

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: available
            ? () => context.read<CartController>().addProduct(product)
            : null,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      product.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  IconButton.filledTonal(
                    tooltip: l10n.productAddToCartTooltip,
                    onPressed: available
                        ? () =>
                              context.read<CartController>().addProduct(product)
                        : null,
                    icon: const Icon(Icons.add_shopping_cart),
                  ),
                ],
              ),
              const Spacer(),
              Text(
                product.category,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.primary,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                l10n.productCostProfit(
                  moneyFormatterFor(context).format(product.cost),
                  moneyFormatterFor(context).format(product.profit),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall,
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Expanded(
                    child: MoneyText(
                      product.price,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  Text(
                    l10n.productStockLeft(product.stock),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: available
                          ? (theme.brightness == Brightness.dark
                                ? Colors.white
                                : Colors.black54)
                          : theme.colorScheme.error,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
