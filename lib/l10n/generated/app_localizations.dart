import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// App name shown in the home AppBar and window title
  ///
  /// In en, this message translates to:
  /// **'Codra Solutions'**
  String get appTitle;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @loginEmployeeTab.
  ///
  /// In en, this message translates to:
  /// **'Employee'**
  String get loginEmployeeTab;

  /// No description provided for @loginAdminTab.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get loginAdminTab;

  /// No description provided for @loginAdminEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Admin Email'**
  String get loginAdminEmailLabel;

  /// No description provided for @loginEmployeeEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Employee Email'**
  String get loginEmployeeEmailLabel;

  /// No description provided for @loginPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get loginPasswordLabel;

  /// No description provided for @loginContinueButton.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get loginContinueButton;

  /// No description provided for @posAdminProductsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Admin products'**
  String get posAdminProductsTooltip;

  /// No description provided for @posReturnsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Returns'**
  String get posReturnsTooltip;

  /// No description provided for @posSalesHistoryTooltip.
  ///
  /// In en, this message translates to:
  /// **'Sales history'**
  String get posSalesHistoryTooltip;

  /// No description provided for @posRefreshProductsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Refresh products'**
  String get posRefreshProductsTooltip;

  /// No description provided for @posLogoutTooltip.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get posLogoutTooltip;

  /// No description provided for @posMoreTooltip.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get posMoreTooltip;

  /// No description provided for @posSettingsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get posSettingsTooltip;

  /// No description provided for @posProceedToCheckout.
  ///
  /// In en, this message translates to:
  /// **'Proceed to Checkout'**
  String get posProceedToCheckout;

  /// No description provided for @posMetricProducts.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get posMetricProducts;

  /// No description provided for @posMetricCartItems.
  ///
  /// In en, this message translates to:
  /// **'Cart items'**
  String get posMetricCartItems;

  /// No description provided for @posMetricRevenue.
  ///
  /// In en, this message translates to:
  /// **'Revenue'**
  String get posMetricRevenue;

  /// No description provided for @posMetricProfit.
  ///
  /// In en, this message translates to:
  /// **'Profit'**
  String get posMetricProfit;

  /// No description provided for @posProductCatalogTitle.
  ///
  /// In en, this message translates to:
  /// **'Product Catalog'**
  String get posProductCatalogTitle;

  /// No description provided for @posSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search products or barcode'**
  String get posSearchHint;

  /// No description provided for @posNoMatchingProducts.
  ///
  /// In en, this message translates to:
  /// **'No matching products.'**
  String get posNoMatchingProducts;

  /// No description provided for @posAllCategories.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get posAllCategories;

  /// No description provided for @cartTitle.
  ///
  /// In en, this message translates to:
  /// **'Current Sale'**
  String get cartTitle;

  /// No description provided for @cartClearTooltip.
  ///
  /// In en, this message translates to:
  /// **'Clear cart'**
  String get cartClearTooltip;

  /// No description provided for @cartDecreaseQtyTooltip.
  ///
  /// In en, this message translates to:
  /// **'Decrease quantity'**
  String get cartDecreaseQtyTooltip;

  /// No description provided for @cartIncreaseQtyTooltip.
  ///
  /// In en, this message translates to:
  /// **'Increase quantity'**
  String get cartIncreaseQtyTooltip;

  /// No description provided for @cartEmpty.
  ///
  /// In en, this message translates to:
  /// **'Cart is empty'**
  String get cartEmpty;

  /// No description provided for @cartSubtotal.
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get cartSubtotal;

  /// No description provided for @cartTax.
  ///
  /// In en, this message translates to:
  /// **'Tax 14%'**
  String get cartTax;

  /// No description provided for @cartProfit.
  ///
  /// In en, this message translates to:
  /// **'Profit'**
  String get cartProfit;

  /// No description provided for @cartTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get cartTotal;

  /// No description provided for @cartCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get cartCash;

  /// No description provided for @cartCard.
  ///
  /// In en, this message translates to:
  /// **'Card'**
  String get cartCard;

  /// No description provided for @cartCheckoutButton.
  ///
  /// In en, this message translates to:
  /// **'Checkout'**
  String get cartCheckoutButton;

  /// No description provided for @cartLineCostProfit.
  ///
  /// In en, this message translates to:
  /// **'Cost {cost} • Profit {profit}'**
  String cartLineCostProfit(String cost, String profit);

  /// No description provided for @cartSaleSaved.
  ///
  /// In en, this message translates to:
  /// **'Sale #{saleId} saved.'**
  String cartSaleSaved(int saleId);

  /// No description provided for @productAddToCartTooltip.
  ///
  /// In en, this message translates to:
  /// **'Add to cart'**
  String get productAddToCartTooltip;

  /// No description provided for @productCostProfit.
  ///
  /// In en, this message translates to:
  /// **'Cost {cost} • Profit {profit}'**
  String productCostProfit(String cost, String profit);

  /// No description provided for @productStockLeft.
  ///
  /// In en, this message translates to:
  /// **'{count} left'**
  String productStockLeft(int count);

  /// No description provided for @adminConsoleTitle.
  ///
  /// In en, this message translates to:
  /// **'Admin Console'**
  String get adminConsoleTitle;

  /// No description provided for @adminTabCategories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get adminTabCategories;

  /// No description provided for @adminTabProducts.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get adminTabProducts;

  /// No description provided for @adminTabEmployees.
  ///
  /// In en, this message translates to:
  /// **'Employees'**
  String get adminTabEmployees;

  /// No description provided for @adminAddCategory.
  ///
  /// In en, this message translates to:
  /// **'Add Category'**
  String get adminAddCategory;

  /// No description provided for @adminEditCategoryTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit category'**
  String get adminEditCategoryTooltip;

  /// No description provided for @adminDeleteCategoryTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete category'**
  String get adminDeleteCategoryTooltip;

  /// No description provided for @adminCategoryProductCount.
  ///
  /// In en, this message translates to:
  /// **'{count} product(s)'**
  String adminCategoryProductCount(int count);

  /// No description provided for @adminNoProductsInCategory.
  ///
  /// In en, this message translates to:
  /// **'No products in this category.'**
  String get adminNoProductsInCategory;

  /// No description provided for @adminAddCategoryDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Category'**
  String get adminAddCategoryDialogTitle;

  /// No description provided for @adminEditCategoryDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Category'**
  String get adminEditCategoryDialogTitle;

  /// No description provided for @adminCategoryNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Category name'**
  String get adminCategoryNameLabel;

  /// No description provided for @adminDeleteCategoryConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String adminDeleteCategoryConfirmTitle(String name);

  /// No description provided for @adminDeleteCategoryConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This deletes the category and products inside it.'**
  String get adminDeleteCategoryConfirmBody;

  /// No description provided for @adminAddProduct.
  ///
  /// In en, this message translates to:
  /// **'Add Product'**
  String get adminAddProduct;

  /// No description provided for @adminEditProductTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit product'**
  String get adminEditProductTooltip;

  /// No description provided for @adminDeleteProductTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete product'**
  String get adminDeleteProductTooltip;

  /// No description provided for @adminProductSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{category} • {barcode} • {stock} left'**
  String adminProductSubtitle(String category, String barcode, int stock);

  /// No description provided for @adminProductProfitLabel.
  ///
  /// In en, this message translates to:
  /// **'Profit {profit}'**
  String adminProductProfitLabel(String profit);

  /// No description provided for @adminAddProductDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Product'**
  String get adminAddProductDialogTitle;

  /// No description provided for @adminEditProductDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Product'**
  String get adminEditProductDialogTitle;

  /// No description provided for @adminProductNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Product name'**
  String get adminProductNameLabel;

  /// No description provided for @adminBarcodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Barcode'**
  String get adminBarcodeLabel;

  /// No description provided for @adminCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get adminCategoryLabel;

  /// No description provided for @adminCostLabel.
  ///
  /// In en, this message translates to:
  /// **'Cost'**
  String get adminCostLabel;

  /// No description provided for @adminSellingPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Selling price'**
  String get adminSellingPriceLabel;

  /// No description provided for @adminStockLabel.
  ///
  /// In en, this message translates to:
  /// **'Stock'**
  String get adminStockLabel;

  /// No description provided for @adminDeleteProductConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String adminDeleteProductConfirmTitle(String name);

  /// No description provided for @adminDeleteProductConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This removes the product from the catalog.'**
  String get adminDeleteProductConfirmBody;

  /// No description provided for @adminCreateEmployeeAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Employee Account'**
  String get adminCreateEmployeeAccount;

  /// No description provided for @adminEditEmployeeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit employee'**
  String get adminEditEmployeeTooltip;

  /// No description provided for @adminDeleteEmployeeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete employee'**
  String get adminDeleteEmployeeTooltip;

  /// No description provided for @adminCreateEmployeeDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Create Employee'**
  String get adminCreateEmployeeDialogTitle;

  /// No description provided for @adminEditEmployeeDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Employee'**
  String get adminEditEmployeeDialogTitle;

  /// No description provided for @adminNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get adminNameLabel;

  /// No description provided for @adminEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get adminEmailLabel;

  /// No description provided for @adminPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get adminPasswordLabel;

  /// No description provided for @adminDeleteEmployeeConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String adminDeleteEmployeeConfirmTitle(String name);

  /// No description provided for @adminDeleteEmployeeConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This employee will no longer be able to sign in.'**
  String get adminDeleteEmployeeConfirmBody;

  /// No description provided for @returnsTitle.
  ///
  /// In en, this message translates to:
  /// **'Returns'**
  String get returnsTitle;

  /// No description provided for @returnsRefreshTooltip.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get returnsRefreshTooltip;

  /// No description provided for @returnsNoSalesAvailable.
  ///
  /// In en, this message translates to:
  /// **'No sales available.'**
  String get returnsNoSalesAvailable;

  /// No description provided for @returnsNoReturnsYet.
  ///
  /// In en, this message translates to:
  /// **'No returns yet.'**
  String get returnsNoReturnsYet;

  /// No description provided for @returnsSaleNumber.
  ///
  /// In en, this message translates to:
  /// **'Sale #{id}'**
  String returnsSaleNumber(int id);

  /// No description provided for @returnsDatePaymentMethod.
  ///
  /// In en, this message translates to:
  /// **'{date} • {method}'**
  String returnsDatePaymentMethod(String date, String method);

  /// No description provided for @returnsAvailableCount.
  ///
  /// In en, this message translates to:
  /// **'{returnable} of {total} available to return'**
  String returnsAvailableCount(int returnable, int total);

  /// No description provided for @returnsReturnButton.
  ///
  /// In en, this message translates to:
  /// **'Return'**
  String get returnsReturnButton;

  /// No description provided for @returnsDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Return {productName}'**
  String returnsDialogTitle(String productName);

  /// No description provided for @returnsQuantityLabel.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get returnsQuantityLabel;

  /// No description provided for @returnsMaxHelper.
  ///
  /// In en, this message translates to:
  /// **'Max {max}'**
  String returnsMaxHelper(int max);

  /// No description provided for @returnsReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get returnsReasonLabel;

  /// No description provided for @returnsReasonDefault.
  ///
  /// In en, this message translates to:
  /// **'Customer return'**
  String get returnsReasonDefault;

  /// No description provided for @returnsConfirmButton.
  ///
  /// In en, this message translates to:
  /// **'Confirm Return'**
  String get returnsConfirmButton;

  /// No description provided for @returnsInvalidQuantity.
  ///
  /// In en, this message translates to:
  /// **'Invalid return quantity.'**
  String get returnsInvalidQuantity;

  /// No description provided for @returnsRecordedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Return recorded and stock restored.'**
  String get returnsRecordedSuccess;

  /// No description provided for @returnsHistoryItemTitle.
  ///
  /// In en, this message translates to:
  /// **'{quantity} x {productName}'**
  String returnsHistoryItemTitle(int quantity, String productName);

  /// No description provided for @returnsHistoryItemSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sale #{saleId} • {date} • {reason}'**
  String returnsHistoryItemSubtitle(int saleId, String date, String reason);

  /// No description provided for @salesHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Last 60 Days Checkout'**
  String get salesHistoryTitle;

  /// No description provided for @salesHistoryRefreshTooltip.
  ///
  /// In en, this message translates to:
  /// **'Refresh sales'**
  String get salesHistoryRefreshTooltip;

  /// No description provided for @salesHistoryNoSales.
  ///
  /// In en, this message translates to:
  /// **'No sales in the last 60 days.'**
  String get salesHistoryNoSales;

  /// No description provided for @salesHistoryCheckoutCount.
  ///
  /// In en, this message translates to:
  /// **'{count} checkout(s)'**
  String salesHistoryCheckoutCount(int count);

  /// No description provided for @salesHistoryTaxLabel.
  ///
  /// In en, this message translates to:
  /// **'Tax {tax}'**
  String salesHistoryTaxLabel(String tax);

  /// No description provided for @salesHistoryProfitLabel.
  ///
  /// In en, this message translates to:
  /// **'Profit {profit}'**
  String salesHistoryProfitLabel(String profit);

  /// No description provided for @salesHistorySaleNumberDate.
  ///
  /// In en, this message translates to:
  /// **'Sale #{id} • {time}'**
  String salesHistorySaleNumberDate(int id, String time);

  /// No description provided for @salesHistorySaleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{method} • Tax {tax} • Profit {profit}'**
  String salesHistorySaleSubtitle(String method, String tax, String profit);

  /// No description provided for @salesHistoryItemQuantityName.
  ///
  /// In en, this message translates to:
  /// **'{quantity} x {productName}'**
  String salesHistoryItemQuantityName(int quantity, String productName);

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsThemeSection.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsThemeSection;

  /// No description provided for @settingsThemeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsThemeLight;

  /// No description provided for @settingsThemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsThemeDark;

  /// No description provided for @settingsThemeAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get settingsThemeAuto;

  /// No description provided for @settingsLanguageSection.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguageSection;

  /// No description provided for @settingsLanguageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get settingsLanguageEnglish;

  /// No description provided for @settingsLanguageArabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get settingsLanguageArabic;

  /// No description provided for @settingsFontSizeSection.
  ///
  /// In en, this message translates to:
  /// **'Font size'**
  String get settingsFontSizeSection;

  /// No description provided for @settingsFontSizeSmall.
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get settingsFontSizeSmall;

  /// No description provided for @settingsFontSizeMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get settingsFontSizeMedium;

  /// No description provided for @settingsFontSizeLarge.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get settingsFontSizeLarge;

  /// No description provided for @exportSales.
  ///
  /// In en, this message translates to:
  /// **'Sales Report'**
  String get exportSales;

  /// No description provided for @exportProducts.
  ///
  /// In en, this message translates to:
  /// **'Products Report'**
  String get exportProducts;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
