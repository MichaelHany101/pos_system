// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Codra Solutions';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get refresh => 'Refresh';

  @override
  String get loginEmployeeTab => 'Employee';

  @override
  String get loginAdminTab => 'Admin';

  @override
  String get loginAdminEmailLabel => 'Admin Email';

  @override
  String get loginEmployeeEmailLabel => 'Employee Email';

  @override
  String get loginPasswordLabel => 'Password';

  @override
  String get loginContinueButton => 'Continue';

  @override
  String get posAdminProductsTooltip => 'Admin products';

  @override
  String get posReturnsTooltip => 'Returns';

  @override
  String get posSalesHistoryTooltip => 'Sales history';

  @override
  String get posRefreshProductsTooltip => 'Refresh products';

  @override
  String get posLogoutTooltip => 'Logout';

  @override
  String get posMoreTooltip => 'More';

  @override
  String get posSettingsTooltip => 'Settings';

  @override
  String get posProceedToCheckout => 'Proceed to Checkout';

  @override
  String get posMetricProducts => 'Products';

  @override
  String get posMetricCartItems => 'Cart items';

  @override
  String get posMetricRevenue => 'Revenue';

  @override
  String get posMetricProfit => 'Profit';

  @override
  String get posProductCatalogTitle => 'Product Catalog';

  @override
  String get posSearchHint => 'Search products or barcode';

  @override
  String get posNoMatchingProducts => 'No matching products.';

  @override
  String get posAllCategories => 'All';

  @override
  String get cartTitle => 'Current Sale';

  @override
  String get cartClearTooltip => 'Clear cart';

  @override
  String get cartDecreaseQtyTooltip => 'Decrease quantity';

  @override
  String get cartIncreaseQtyTooltip => 'Increase quantity';

  @override
  String get cartEmpty => 'Cart is empty';

  @override
  String get cartSubtotal => 'Subtotal';

  @override
  String get cartTax => 'Tax 14%';

  @override
  String get cartProfit => 'Profit';

  @override
  String get cartTotal => 'Total';

  @override
  String get cartCash => 'Cash';

  @override
  String get cartCard => 'Card';

  @override
  String get cartCheckoutButton => 'Checkout';

  @override
  String cartLineCostProfit(String cost, String profit) {
    return 'Cost $cost • Profit $profit';
  }

  @override
  String cartSaleSaved(int saleId) {
    return 'Sale #$saleId saved.';
  }

  @override
  String get productAddToCartTooltip => 'Add to cart';

  @override
  String productCostProfit(String cost, String profit) {
    return 'Cost $cost • Profit $profit';
  }

  @override
  String productStockLeft(int count) {
    return '$count left';
  }

  @override
  String get adminConsoleTitle => 'Admin Console';

  @override
  String get adminTabCategories => 'Categories';

  @override
  String get adminTabProducts => 'Products';

  @override
  String get adminTabEmployees => 'Employees';

  @override
  String get adminAddCategory => 'Add Category';

  @override
  String get adminEditCategoryTooltip => 'Edit category';

  @override
  String get adminDeleteCategoryTooltip => 'Delete category';

  @override
  String adminCategoryProductCount(int count) {
    return '$count product(s)';
  }

  @override
  String get adminNoProductsInCategory => 'No products in this category.';

  @override
  String get adminAddCategoryDialogTitle => 'Add Category';

  @override
  String get adminEditCategoryDialogTitle => 'Edit Category';

  @override
  String get adminCategoryNameLabel => 'Category name';

  @override
  String adminDeleteCategoryConfirmTitle(String name) {
    return 'Delete $name?';
  }

  @override
  String get adminDeleteCategoryConfirmBody =>
      'This deletes the category and products inside it.';

  @override
  String get adminAddProduct => 'Add Product';

  @override
  String get adminEditProductTooltip => 'Edit product';

  @override
  String get adminDeleteProductTooltip => 'Delete product';

  @override
  String adminProductSubtitle(String category, String barcode, int stock) {
    return '$category • $barcode • $stock left';
  }

  @override
  String adminProductProfitLabel(String profit) {
    return 'Profit $profit';
  }

  @override
  String get adminAddProductDialogTitle => 'Add Product';

  @override
  String get adminEditProductDialogTitle => 'Edit Product';

  @override
  String get adminProductNameLabel => 'Product name';

  @override
  String get adminBarcodeLabel => 'Barcode';

  @override
  String get adminCategoryLabel => 'Category';

  @override
  String get adminCostLabel => 'Cost';

  @override
  String get adminSellingPriceLabel => 'Selling price';

  @override
  String get adminStockLabel => 'Stock';

  @override
  String adminDeleteProductConfirmTitle(String name) {
    return 'Delete $name?';
  }

  @override
  String get adminDeleteProductConfirmBody =>
      'This removes the product from the catalog.';

  @override
  String get adminCreateEmployeeAccount => 'Create Employee Account';

  @override
  String get adminEditEmployeeTooltip => 'Edit employee';

  @override
  String get adminDeleteEmployeeTooltip => 'Delete employee';

  @override
  String get adminCreateEmployeeDialogTitle => 'Create Employee';

  @override
  String get adminEditEmployeeDialogTitle => 'Edit Employee';

  @override
  String get adminNameLabel => 'Name';

  @override
  String get adminEmailLabel => 'Email';

  @override
  String get adminPasswordLabel => 'Password';

  @override
  String adminDeleteEmployeeConfirmTitle(String name) {
    return 'Delete $name?';
  }

  @override
  String get adminDeleteEmployeeConfirmBody =>
      'This employee will no longer be able to sign in.';

  @override
  String get returnsTitle => 'Returns';

  @override
  String get returnsRefreshTooltip => 'Refresh';

  @override
  String get returnsNoSalesAvailable => 'No sales available.';

  @override
  String get returnsNoReturnsYet => 'No returns yet.';

  @override
  String returnsSaleNumber(int id) {
    return 'Sale #$id';
  }

  @override
  String returnsDatePaymentMethod(String date, String method) {
    return '$date • $method';
  }

  @override
  String returnsAvailableCount(int returnable, int total) {
    return '$returnable of $total available to return';
  }

  @override
  String get returnsReturnButton => 'Return';

  @override
  String returnsDialogTitle(String productName) {
    return 'Return $productName';
  }

  @override
  String get returnsQuantityLabel => 'Quantity';

  @override
  String returnsMaxHelper(int max) {
    return 'Max $max';
  }

  @override
  String get returnsReasonLabel => 'Reason';

  @override
  String get returnsReasonDefault => 'Customer return';

  @override
  String get returnsConfirmButton => 'Confirm Return';

  @override
  String get returnsInvalidQuantity => 'Invalid return quantity.';

  @override
  String get returnsRecordedSuccess => 'Return recorded and stock restored.';

  @override
  String returnsHistoryItemTitle(int quantity, String productName) {
    return '$quantity x $productName';
  }

  @override
  String returnsHistoryItemSubtitle(int saleId, String date, String reason) {
    return 'Sale #$saleId • $date • $reason';
  }

  @override
  String get salesHistoryTitle => 'Last 60 Days Checkout';

  @override
  String get salesHistoryRefreshTooltip => 'Refresh sales';

  @override
  String get salesHistoryNoSales => 'No sales in the last 60 days.';

  @override
  String salesHistoryCheckoutCount(int count) {
    return '$count checkout(s)';
  }

  @override
  String salesHistoryTaxLabel(String tax) {
    return 'Tax $tax';
  }

  @override
  String salesHistoryProfitLabel(String profit) {
    return 'Profit $profit';
  }

  @override
  String salesHistorySaleNumberDate(int id, String time) {
    return 'Sale #$id • $time';
  }

  @override
  String salesHistorySaleSubtitle(String method, String tax, String profit) {
    return '$method • Tax $tax • Profit $profit';
  }

  @override
  String salesHistoryItemQuantityName(int quantity, String productName) {
    return '$quantity x $productName';
  }

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsThemeSection => 'Theme';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsThemeAuto => 'Auto';

  @override
  String get settingsLanguageSection => 'Language';

  @override
  String get settingsLanguageEnglish => 'English';

  @override
  String get settingsLanguageArabic => 'Arabic';

  @override
  String get settingsFontSizeSection => 'Font size';

  @override
  String get settingsFontSizeSmall => 'Small';

  @override
  String get settingsFontSizeMedium => 'Medium';

  @override
  String get settingsFontSizeLarge => 'Large';

  @override
  String get exportSales => 'Sales Report';

  @override
  String get exportProducts => 'Products Report';
}
