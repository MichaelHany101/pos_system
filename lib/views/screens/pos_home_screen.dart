import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../controllers/auth_controller.dart';
import '../../controllers/cart_controller.dart';
import '../../controllers/product_controller.dart';
import '../../controllers/returns_controller.dart';
import '../../controllers/sales_controller.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../models/product.dart';
import '../widgets/cart_panel.dart';
import '../widgets/metric_tile.dart';
import '../widgets/money_text.dart';
import '../widgets/product_tile.dart';
import 'admin_products_screen.dart';
import 'login_screen.dart';
import 'returns_screen.dart';
import 'sales_history_screen.dart';
import 'settings_screen.dart';

class PosHomeScreen extends StatefulWidget {
  const PosHomeScreen({super.key});

  @override
  State<PosHomeScreen> createState() => _PosHomeScreenState();
}

class _PosHomeScreenState extends State<PosHomeScreen> {
  String _query = '';
  String _category = 'All';

  @override
  Widget build(BuildContext context) {
    final productsController = context.watch<ProductController>();
    final auth = context.watch<AuthController>();
    final cart = context.watch<CartController>();
    final sales = context.watch<SalesController>();
    final returns = context.watch<ReturnsController>();
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    // Net figures subtract returns from gross sales so the metric tiles
    // reflect actual revenue/profit after refunds.
    final netRevenue = (sales.revenue - returns.totalRefunded).clamp(
      0.0,
      double.infinity,
    );
    // Profit lost per return = refunded subtotal (pre-tax) × overall margin.
    // Using the aggregate margin across all sales is an approximation, but
    // it's consistent and directionally correct without needing per-return
    // cost data stored in the database.
    final grossSubtotal = sales.revenue / 1.14;
    final overallMargin = grossSubtotal > 0
        ? sales.profit / grossSubtotal
        : 0.0;
    final refundedSubtotal = returns.totalRefunded / 1.14;
    final netProfit = (sales.profit - refundedSubtotal * overallMargin).clamp(
      0.0,
      double.infinity,
    );

    final products = productsController.products.where((product) {
      final matchesCategory =
          _category == 'All' || product.category == _category;
      final normalizedQuery = _query.toLowerCase();
      final matchesQuery =
          product.name.toLowerCase().contains(normalizedQuery) ||
          product.barcode.toLowerCase().contains(normalizedQuery);
      return matchesCategory && matchesQuery;
    }).toList();

    final categories = [
      'All',
      ...{for (final product in productsController.products) product.category},
    ];

    void openAdmin() => Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const AdminProductsScreen()));
    void openReturns() => Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const ReturnsScreen()));
    void openSalesHistory() => Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const SalesHistoryScreen()));
    void openSettings() => Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const SettingsScreen()));
    void logout() {
      context.read<AuthController>().logout();
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (_) => const LoginScreen()));
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: theme.colorScheme.tertiaryFixedDim,
        foregroundColor: theme.colorScheme.onTertiary,

        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/images/codra_logo.png', height: 34),
            const SizedBox(width: 10),
            Flexible(
              child: Text(l10n.appTitle, overflow: TextOverflow.ellipsis),
            ),
          ],
        ),
        actions: [
          LayoutBuilder(
            builder: (context, constraints) {
              // A normal phone-width AppBar can't fit a logo + title plus
              // 7 action widgets, so on narrow screens collapse the
              // secondary actions into a single overflow menu.
              final isNarrow = MediaQuery.of(context).size.width < 700;

              if (!isNarrow) {
                return Row(
                  children: [
                    if (auth.isAdmin)
                      IconButton(
                        tooltip: l10n.posAdminProductsTooltip,
                        onPressed: openAdmin,
                        icon: const Icon(Icons.add_business),
                      ),
                    IconButton(
                      tooltip: l10n.posReturnsTooltip,
                      onPressed: openReturns,
                      icon: const Icon(Icons.assignment_return_outlined),
                    ),
                    IconButton(
                      tooltip: l10n.posSalesHistoryTooltip,
                      onPressed: openSalesHistory,
                      icon: const Icon(Icons.history),
                    ),
                    IconButton(
                      tooltip: l10n.posRefreshProductsTooltip,
                      onPressed: productsController.loadProducts,
                      icon: const Icon(Icons.refresh),
                    ),
                    IconButton(
                      tooltip: l10n.posSettingsTooltip,
                      onPressed: openSettings,
                      icon: const Icon(Icons.settings_outlined),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Center(child: Text(auth.roleLabel)),
                    ),
                    IconButton(
                      tooltip: l10n.posLogoutTooltip,
                      onPressed: logout,
                      icon: const Icon(Icons.logout),
                    ),
                  ],
                );
              }

              return Row(
                children: [
                  IconButton(
                    tooltip: l10n.posRefreshProductsTooltip,
                    onPressed: productsController.loadProducts,
                    icon: const Icon(Icons.refresh),
                  ),
                  PopupMenuButton<VoidCallback>(
                    tooltip: l10n.posMoreTooltip,
                    onSelected: (action) => action(),
                    itemBuilder: (context) => [
                      if (auth.isAdmin)
                        PopupMenuItem(
                          value: openAdmin,
                          child: ListTile(
                            leading: const Icon(Icons.add_business),
                            title: Text(l10n.posAdminProductsTooltip),
                          ),
                        ),
                      PopupMenuItem(
                        value: openReturns,
                        child: ListTile(
                          leading: const Icon(Icons.assignment_return_outlined),
                          title: Text(l10n.posReturnsTooltip),
                        ),
                      ),
                      PopupMenuItem(
                        value: openSalesHistory,
                        child: ListTile(
                          leading: const Icon(Icons.history),
                          title: Text(l10n.posSalesHistoryTooltip),
                        ),
                      ),
                      PopupMenuItem(
                        value: openSettings,
                        child: ListTile(
                          leading: const Icon(Icons.settings_outlined),
                          title: Text(l10n.posSettingsTooltip),
                        ),
                      ),
                      PopupMenuItem(
                        value: () {},
                        enabled: false,
                        child: ListTile(
                          leading: const Icon(Icons.badge_outlined),
                          title: Text(auth.roleLabel),
                        ),
                      ),
                      PopupMenuItem(
                        value: logout,
                        child: ListTile(
                          leading: const Icon(Icons.logout),
                          title: Text(l10n.posLogoutTooltip),
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ],
      ),
      floatingActionButton: MediaQuery.of(context).size.width >= 980
          ? null
          : Badge(
              label: Text('${cart.itemCount}'),
              isLabelVisible: cart.itemCount > 0,
              offset: const Offset(-8, 8),
              child: FloatingActionButton.extended(
                onPressed: () => _showCartSheet(context),
                icon: const Icon(Icons.point_of_sale),
                label: Text(l10n.posProceedToCheckout),
              ),
            ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 980;

            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  GridView(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: wide ? 4 : 2,
                      mainAxisExtent: 88,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                    children: [
                      MetricTile(
                        icon: Icons.inventory_2_outlined,
                        label: l10n.posMetricProducts,
                        value: '${productsController.products.length}',
                        color: theme.colorScheme.primary,
                      ),
                      MetricTile(
                        icon: Icons.shopping_bag_outlined,
                        label: l10n.posMetricCartItems,
                        value: '${cart.itemCount}',
                        color: const Color(0xFF7C3AED),
                      ),
                      MetricTile(
                        icon: Icons.payments_outlined,
                        label: l10n.posMetricRevenue,
                        value: MoneyTextFormatter.format(netRevenue, context),
                        color: theme.colorScheme.secondary,
                      ),
                      MetricTile(
                        icon: Icons.trending_up,
                        label: l10n.posMetricProfit,
                        value: MoneyTextFormatter.format(netProfit, context),
                        color: const Color(0xFF16A34A),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: wide
                        ? Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                flex: 3,
                                child: _ProductCatalog(
                                  products: products,
                                  categories: categories,
                                  selectedCategory: _category,
                                  isLoading: productsController.isLoading,
                                  errorMessage: productsController.errorMessage,
                                  onQueryChanged: (value) =>
                                      setState(() => _query = value),
                                  onCategoryChanged: (value) =>
                                      setState(() => _category = value),
                                ),
                              ),
                              const SizedBox(width: 16),
                              const SizedBox(width: 390, child: CartPanel()),
                            ],
                          )
                        : _ProductCatalog(
                            products: products,
                            categories: categories,
                            selectedCategory: _category,
                            isLoading: productsController.isLoading,
                            errorMessage: productsController.errorMessage,
                            onQueryChanged: (value) =>
                                setState(() => _query = value),
                            onCategoryChanged: (value) =>
                                setState(() => _category = value),
                          ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Future<void> _showCartSheet(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return DraggableScrollableSheet(
          initialChildSize: 0.85,
          minChildSize: 0.5,
          maxChildSize: 0.95,
          expand: false,
          builder: (context, scrollController) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: Column(
                children: [
                  Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: Theme.of(context).disabledColor,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  Expanded(
                    child: CartPanel(
                      scrollController: scrollController,
                      onCheckoutComplete: (saleId) {
                        Navigator.of(sheetContext).pop();
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

class _ProductCatalog extends StatelessWidget {
  const _ProductCatalog({
    required this.products,
    required this.categories,
    required this.selectedCategory,
    required this.isLoading,
    required this.errorMessage,
    required this.onQueryChanged,
    required this.onCategoryChanged,
  });

  final List<Product> products;
  final List<String> categories;
  final String selectedCategory;
  final bool isLoading;
  final String? errorMessage;
  final ValueChanged<String> onQueryChanged;
  final ValueChanged<String> onCategoryChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.posProductCatalogTitle,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                DropdownButton<String>(
                  value: selectedCategory,
                  items: [
                    for (final category in categories)
                      DropdownMenuItem(
                        value: category,
                        child: Text(
                          category == 'All' ? l10n.posAllCategories : category,
                        ),
                      ),
                  ],
                  onChanged: (value) {
                    if (value != null) onCategoryChanged(value);
                  },
                ),
              ],
            ),
            const SizedBox(height: 12),
            TextField(
              onChanged: onQueryChanged,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: l10n.posSearchHint,
              ),
            ),
            const SizedBox(height: 14),
            Expanded(
              child: _CatalogBody(
                products: products,
                isLoading: isLoading,
                errorMessage: errorMessage,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CatalogBody extends StatelessWidget {
  const _CatalogBody({
    required this.products,
    required this.isLoading,
    required this.errorMessage,
  });

  final List<Product> products;
  final bool isLoading;
  final String? errorMessage;

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (errorMessage != null) {
      return Center(child: Text(errorMessage!));
    }

    if (products.isEmpty) {
      return Center(
        child: Text(AppLocalizations.of(context).posNoMatchingProducts),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 760
            ? 3
            : constraints.maxWidth >= 480
            ? 2
            : 1;

        return GridView.builder(
          itemCount: products.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            mainAxisExtent: 188,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemBuilder: (context, index) =>
              ProductTile(product: products[index]),
        );
      },
    );
  }
}

class MoneyTextFormatter {
  MoneyTextFormatter._();

  static String format(double amount, BuildContext context) {
    return moneyFormatterFor(context).format(amount);
  }
}
