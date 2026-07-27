import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../controllers/employee_controller.dart';
import '../../controllers/product_controller.dart';
import '../../controllers/sales_controller.dart';
import '../../controllers/settings_controller.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../models/category.dart';
import '../../models/employee_account.dart';
import '../../models/product.dart';
import '../../services/pdf_export_service.dart';
import '../widgets/money_text.dart';

class AdminProductsScreen extends StatefulWidget {
  const AdminProductsScreen({super.key});

  @override
  State<AdminProductsScreen> createState() => _AdminProductsScreenState();
}

class _AdminProductsScreenState extends State<AdminProductsScreen> {
  bool _exporting = false;

  Future<void> _export(Future<void> Function() task) async {
    if (_exporting) return;
    setState(() => _exporting = true);
    try {
      await task();
    } on PdfExportException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.message),
            backgroundColor: Theme.of(context).colorScheme.error,
            duration: const Duration(seconds: 6),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.toString()),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final products = context.watch<ProductController>().products;
    final sales = context.watch<SalesController>().sales;
    final language = context.watch<SettingsController>().language;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.adminConsoleTitle),
          actions: [
            if (_exporting)
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Center(
                  child: SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
              )
            else
              PopupMenuButton<_ExportType>(
                icon: const Icon(Icons.download_outlined),
                tooltip: 'Export PDF',
                onSelected: (type) {
                  switch (type) {
                    case _ExportType.products:
                      _export(
                        () => PdfExportService.exportProducts(
                          products: products,
                          l10n: l10n,
                          language: language,
                        ),
                      );
                      break;
                    case _ExportType.sales:
                      _export(
                        () => PdfExportService.exportSales(
                          sales: sales,
                          l10n: l10n,
                          language: language,
                        ),
                      );
                      break;
                  }
                },
                itemBuilder: (context) => [
                  PopupMenuItem(
                    value: _ExportType.products,
                    child: ListTile(
                      leading: const Icon(Icons.inventory_2_outlined),
                      title: Text(l10n.exportProducts),
                    ),
                  ),
                  PopupMenuItem(
                    value: _ExportType.sales,
                    child: ListTile(
                      leading: const Icon(Icons.receipt_long_outlined),
                      title: Text(l10n.exportSales),
                    ),
                  ),
                ],
              ),
          ],
          bottom: TabBar(
            tabs: [
              Tab(
                icon: const Icon(Icons.category_outlined),
                text: l10n.adminTabCategories,
              ),
              Tab(
                icon: const Icon(Icons.inventory_2_outlined),
                text: l10n.adminTabProducts,
              ),
              Tab(
                icon: const Icon(Icons.people_outline),
                text: l10n.adminTabEmployees,
              ),
            ],
          ),
        ),
        body: const TabBarView(
          children: [_CategoriesTab(), _ProductsTab(), _EmployeesTab()],
        ),
      ),
    );
  }
}

enum _ExportType { products, sales }

class _CategoriesTab extends StatelessWidget {
  const _CategoriesTab();

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<ProductController>();
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: controller.categories.length + 1,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        if (index == 0) {
          return Align(
            alignment: AlignmentDirectional.centerStart,
            child: FilledButton.icon(
              onPressed: () => _showCategoryDialog(context),
              icon: const Icon(Icons.add),
              label: Text(l10n.adminAddCategory),
              style: FilledButton.styleFrom(
                foregroundColor: theme.brightness == Brightness.dark
                    ? Colors.white
                    : null,
              ),
            ),
          );
        }

        final category = controller.categories[index - 1];
        final products = controller.products
            .where((product) => product.category == category.name)
            .toList();

        return Card(
          child: ExpansionTile(
            leading: const Icon(Icons.category_outlined),
            title: Text(category.name),
            subtitle: Text(
              l10n.adminCategoryProductCount(category.productCount),
            ),
            trailing: Wrap(
              spacing: 4,
              children: [
                IconButton(
                  tooltip: l10n.adminEditCategoryTooltip,
                  onPressed: () =>
                      _showCategoryDialog(context, category: category),
                  icon: const Icon(Icons.edit_outlined),
                ),
                IconButton(
                  tooltip: l10n.adminDeleteCategoryTooltip,
                  onPressed: () => _confirmDeleteCategory(context, category),
                  icon: const Icon(Icons.delete_outline),
                ),
              ],
            ),
            children: [
              if (products.isEmpty)
                ListTile(title: Text(l10n.adminNoProductsInCategory)),
              for (final product in products)
                ListTile(
                  title: Text(product.name),
                  subtitle: Text(product.barcode),
                  trailing: MoneyText(product.price),
                ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _showCategoryDialog(
    BuildContext context, {
    Category? category,
  }) async {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final nameController = TextEditingController(text: category?.name ?? '');
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          category == null
              ? l10n.adminAddCategoryDialogTitle
              : l10n.adminEditCategoryDialogTitle,
        ),
        content: TextField(
          controller: nameController,
          decoration: InputDecoration(labelText: l10n.adminCategoryNameLabel),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            style: FilledButton.styleFrom(
              foregroundColor: theme.brightness == Brightness.dark
                  ? Colors.white
                  : null,
            ),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(nameController.text),
            style: FilledButton.styleFrom(
              foregroundColor: theme.brightness == Brightness.dark
                  ? Colors.white
                  : null,
            ),
            child: Text(l10n.save),
          ),
        ],
      ),
    );
    final name = result?.trim();
    if (name == null || name.isEmpty || !context.mounted) return;

    await context.read<ProductController>().saveCategory(
      Category(id: category?.id, name: name),
      oldName: category?.name,
    );
  }

  Future<void> _confirmDeleteCategory(
    BuildContext context,
    Category category,
  ) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await _confirm(
      context,
      l10n.adminDeleteCategoryConfirmTitle(category.name),
      l10n.adminDeleteCategoryConfirmBody,
    );
    if (confirmed && context.mounted) {
      await context.read<ProductController>().deleteCategory(category);
    }
  }
}

class _ProductsTab extends StatelessWidget {
  const _ProductsTab();

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<ProductController>();
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: controller.products.length + 1,
      separatorBuilder: (context, index) => const Divider(height: 16),
      itemBuilder: (context, index) {
        if (index == 0) {
          return Align(
            alignment: AlignmentDirectional.centerStart,
            child: FilledButton.icon(
              onPressed: () => _showProductDialog(context),
              icon: const Icon(Icons.add),
              label: Text(l10n.adminAddProduct),
              style: FilledButton.styleFrom(
                foregroundColor: theme.brightness == Brightness.dark
                    ? Colors.white
                    : null,
              ),
            ),
          );
        }

        final product = controller.products[index - 1];
        return Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Row(
              children: [
                const Icon(Icons.inventory_2_outlined),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        product.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        l10n.adminProductSubtitle(
                          product.category,
                          product.barcode,
                          product.stock,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    MoneyText(product.price),
                    Text(
                      l10n.adminProductProfitLabel(
                        moneyFormatterFor(context).format(product.profit),
                      ),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
                IconButton(
                  tooltip: l10n.adminEditProductTooltip,
                  onPressed: () =>
                      _showProductDialog(context, product: product),
                  icon: const Icon(Icons.edit_outlined),
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(
                    minWidth: 36,
                    minHeight: 36,
                  ),
                ),
                IconButton(
                  tooltip: l10n.adminDeleteProductTooltip,
                  onPressed: () => _confirmDeleteProduct(context, product),
                  icon: const Icon(Icons.delete_outline),
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(
                    minWidth: 36,
                    minHeight: 36,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _showProductDialog(
    BuildContext context, {
    Product? product,
  }) async {
    final l10n = AppLocalizations.of(context);
    final controller = context.read<ProductController>();
    final name = TextEditingController(text: product?.name ?? '');
    final barcode = TextEditingController(text: product?.barcode ?? '');
    final cost = TextEditingController(text: product?.cost.toString() ?? '');
    final price = TextEditingController(text: product?.price.toString() ?? '');
    final stock = TextEditingController(text: product?.stock.toString() ?? '');
    var category =
        product?.category ??
        (controller.categories.isNotEmpty
            ? controller.categories.first.name
            : '');

    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(
            product == null
                ? l10n.adminAddProductDialogTitle
                : l10n.adminEditProductDialogTitle,
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _DialogField(
                  controller: name,
                  label: l10n.adminProductNameLabel,
                ),
                _DialogField(
                  controller: barcode,
                  label: l10n.adminBarcodeLabel,
                ),
                DropdownButtonFormField<String>(
                  initialValue: category.isEmpty ? null : category,
                  decoration: InputDecoration(
                    labelText: l10n.adminCategoryLabel,
                  ),
                  items: [
                    for (final item in controller.categories)
                      DropdownMenuItem(
                        value: item.name,
                        child: Text(item.name),
                      ),
                  ],
                  onChanged: (value) => setState(() => category = value ?? ''),
                ),
                const SizedBox(height: 12),
                _DialogField(
                  controller: cost,
                  label: l10n.adminCostLabel,
                  number: true,
                ),
                _DialogField(
                  controller: price,
                  label: l10n.adminSellingPriceLabel,
                  number: true,
                ),
                _DialogField(
                  controller: stock,
                  label: l10n.adminStockLabel,
                  number: true,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(l10n.save),
            ),
          ],
        ),
      ),
    );

    if (saved != true || !context.mounted) return;
    if (name.text.trim().isEmpty ||
        barcode.text.trim().isEmpty ||
        category.isEmpty) {
      return;
    }

    await controller.saveProduct(
      Product(
        id: product?.id,
        name: name.text.trim(),
        barcode: barcode.text.trim(),
        cost: double.tryParse(cost.text) ?? 0,
        price: double.tryParse(price.text) ?? 0,
        stock: int.tryParse(stock.text) ?? 0,
        category: category,
      ),
    );
  }

  Future<void> _confirmDeleteProduct(
    BuildContext context,
    Product product,
  ) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await _confirm(
      context,
      l10n.adminDeleteProductConfirmTitle(product.name),
      l10n.adminDeleteProductConfirmBody,
    );
    if (confirmed && context.mounted && product.id != null) {
      await context.read<ProductController>().deleteProduct(product.id!);
    }
  }
}

class _EmployeesTab extends StatelessWidget {
  const _EmployeesTab();

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<EmployeeController>();
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: controller.employees.length + 1,
      separatorBuilder: (context, index) => const Divider(height: 16),
      itemBuilder: (context, index) {
        if (index == 0) {
          return Align(
            alignment: AlignmentDirectional.centerStart,
            child: FilledButton.icon(
              onPressed: () => _showEmployeeDialog(context),
              icon: const Icon(Icons.person_add_alt),
              label: Text(l10n.adminCreateEmployeeAccount),
              style: FilledButton.styleFrom(
                foregroundColor: theme.brightness == Brightness.dark
                    ? Colors.white
                    : null,
              ),
            ),
          );
        }

        final employee = controller.employees[index - 1];
        return ListTile(
          leading: const Icon(Icons.badge_outlined),
          title: Text(employee.name),
          subtitle: Text(employee.email),
          trailing: Wrap(
            spacing: 4,
            children: [
              IconButton(
                tooltip: l10n.adminEditEmployeeTooltip,
                onPressed: () =>
                    _showEmployeeDialog(context, employee: employee),
                icon: const Icon(Icons.edit_outlined),
              ),
              IconButton(
                tooltip: l10n.adminDeleteEmployeeTooltip,
                onPressed: () => _confirmDeleteEmployee(context, employee),
                icon: const Icon(Icons.delete_outline),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _showEmployeeDialog(
    BuildContext context, {
    EmployeeAccount? employee,
  }) async {
    final l10n = AppLocalizations.of(context);
    final name = TextEditingController(text: employee?.name ?? '');
    final email = TextEditingController(text: employee?.email ?? '');
    final password = TextEditingController(text: employee?.password ?? '');

    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          employee == null
              ? l10n.adminCreateEmployeeDialogTitle
              : l10n.adminEditEmployeeDialogTitle,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _DialogField(controller: name, label: l10n.adminNameLabel),
            _DialogField(controller: email, label: l10n.adminEmailLabel),
            _DialogField(controller: password, label: l10n.adminPasswordLabel),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.save),
          ),
        ],
      ),
    );

    if (saved != true || !context.mounted) return;
    if (name.text.trim().isEmpty ||
        email.text.trim().isEmpty ||
        password.text.isEmpty) {
      return;
    }

    await context.read<EmployeeController>().saveEmployee(
      EmployeeAccount(
        id: employee?.id,
        name: name.text.trim(),
        email: email.text.trim(),
        password: password.text,
      ),
    );
  }

  Future<void> _confirmDeleteEmployee(
    BuildContext context,
    EmployeeAccount employee,
  ) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await _confirm(
      context,
      l10n.adminDeleteEmployeeConfirmTitle(employee.name),
      l10n.adminDeleteEmployeeConfirmBody,
    );
    if (confirmed && context.mounted && employee.id != null) {
      await context.read<EmployeeController>().deleteEmployee(employee.id!);
    }
  }
}

class _DialogField extends StatelessWidget {
  const _DialogField({
    required this.controller,
    required this.label,
    this.number = false,
  });

  final TextEditingController controller;
  final String label;
  final bool number;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        keyboardType: number ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(labelText: label),
      ),
    );
  }
}

Future<bool> _confirm(BuildContext context, String title, String body) async {
  final l10n = AppLocalizations.of(context);
  return await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(title),
          content: Text(body),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              style: FilledButton.styleFrom(
                foregroundColor: Theme.of(context).brightness == Brightness.dark
                    ? Colors.white
                    : null,
              ),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              style: FilledButton.styleFrom(
                foregroundColor: Theme.of(context).brightness == Brightness.dark
                    ? Colors.white
                    : null,
              ),
              child: Text(l10n.delete),
            ),
          ],
        ),
      ) ??
      false;
}
