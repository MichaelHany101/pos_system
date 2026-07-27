// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'قدرة للحلول';

  @override
  String get cancel => 'إلغاء';

  @override
  String get save => 'حفظ';

  @override
  String get delete => 'حذف';

  @override
  String get edit => 'تعديل';

  @override
  String get refresh => 'تحديث';

  @override
  String get loginEmployeeTab => 'موظف';

  @override
  String get loginAdminTab => 'مسؤول';

  @override
  String get loginAdminEmailLabel => 'بريد المسؤول الإلكتروني';

  @override
  String get loginEmployeeEmailLabel => 'بريد الموظف الإلكتروني';

  @override
  String get loginPasswordLabel => 'كلمة المرور';

  @override
  String get loginContinueButton => 'متابعة';

  @override
  String get posAdminProductsTooltip => 'إدارة المنتجات';

  @override
  String get posReturnsTooltip => 'المرتجعات';

  @override
  String get posSalesHistoryTooltip => 'سجل المبيعات';

  @override
  String get posRefreshProductsTooltip => 'تحديث المنتجات';

  @override
  String get posLogoutTooltip => 'تسجيل الخروج';

  @override
  String get posMoreTooltip => 'المزيد';

  @override
  String get posSettingsTooltip => 'الإعدادات';

  @override
  String get posProceedToCheckout => 'إتمام الطلب';

  @override
  String get posMetricProducts => 'المنتجات';

  @override
  String get posMetricCartItems => 'عناصر السلة';

  @override
  String get posMetricRevenue => 'الإيرادات';

  @override
  String get posMetricProfit => 'الربح';

  @override
  String get posProductCatalogTitle => 'كتالوج المنتجات';

  @override
  String get posSearchHint => 'ابحث عن منتج أو باركود';

  @override
  String get posNoMatchingProducts => 'لا توجد منتجات مطابقة.';

  @override
  String get posAllCategories => 'الكل';

  @override
  String get cartTitle => 'عملية البيع الحالية';

  @override
  String get cartClearTooltip => 'إفراغ السلة';

  @override
  String get cartDecreaseQtyTooltip => 'إنقاص الكمية';

  @override
  String get cartIncreaseQtyTooltip => 'زيادة الكمية';

  @override
  String get cartEmpty => 'السلة فارغة';

  @override
  String get cartSubtotal => 'المجموع الفرعي';

  @override
  String get cartTax => 'الضريبة 14%';

  @override
  String get cartProfit => 'الربح';

  @override
  String get cartTotal => 'الإجمالي';

  @override
  String get cartCash => 'نقدًا';

  @override
  String get cartCard => 'بطاقة';

  @override
  String get cartCheckoutButton => 'الدفع';

  @override
  String cartLineCostProfit(String cost, String profit) {
    return 'التكلفة $cost • الربح $profit';
  }

  @override
  String cartSaleSaved(int saleId) {
    return 'تم حفظ عملية البيع رقم $saleId.';
  }

  @override
  String get productAddToCartTooltip => 'إضافة إلى السلة';

  @override
  String productCostProfit(String cost, String profit) {
    return 'التكلفة $cost • الربح $profit';
  }

  @override
  String productStockLeft(int count) {
    return 'متبقٍ $count';
  }

  @override
  String get adminConsoleTitle => 'لوحة تحكم المسؤول';

  @override
  String get adminTabCategories => 'الفئات';

  @override
  String get adminTabProducts => 'المنتجات';

  @override
  String get adminTabEmployees => 'الموظفون';

  @override
  String get adminAddCategory => 'إضافة فئة';

  @override
  String get adminEditCategoryTooltip => 'تعديل الفئة';

  @override
  String get adminDeleteCategoryTooltip => 'حذف الفئة';

  @override
  String adminCategoryProductCount(int count) {
    return '$count منتج';
  }

  @override
  String get adminNoProductsInCategory => 'لا توجد منتجات في هذه الفئة.';

  @override
  String get adminAddCategoryDialogTitle => 'إضافة فئة';

  @override
  String get adminEditCategoryDialogTitle => 'تعديل الفئة';

  @override
  String get adminCategoryNameLabel => 'اسم الفئة';

  @override
  String adminDeleteCategoryConfirmTitle(String name) {
    return 'حذف $name؟';
  }

  @override
  String get adminDeleteCategoryConfirmBody =>
      'سيؤدي هذا إلى حذف الفئة والمنتجات الموجودة بداخلها.';

  @override
  String get adminAddProduct => 'إضافة منتج';

  @override
  String get adminEditProductTooltip => 'تعديل المنتج';

  @override
  String get adminDeleteProductTooltip => 'حذف المنتج';

  @override
  String adminProductSubtitle(String category, String barcode, int stock) {
    return '$category • $barcode • متبقٍ $stock';
  }

  @override
  String adminProductProfitLabel(String profit) {
    return 'الربح $profit';
  }

  @override
  String get adminAddProductDialogTitle => 'إضافة منتج';

  @override
  String get adminEditProductDialogTitle => 'تعديل المنتج';

  @override
  String get adminProductNameLabel => 'اسم المنتج';

  @override
  String get adminBarcodeLabel => 'الباركود';

  @override
  String get adminCategoryLabel => 'الفئة';

  @override
  String get adminCostLabel => 'التكلفة';

  @override
  String get adminSellingPriceLabel => 'سعر البيع';

  @override
  String get adminStockLabel => 'المخزون';

  @override
  String adminDeleteProductConfirmTitle(String name) {
    return 'حذف $name؟';
  }

  @override
  String get adminDeleteProductConfirmBody =>
      'سيؤدي هذا إلى إزالة المنتج من الكتالوج.';

  @override
  String get adminCreateEmployeeAccount => 'إنشاء حساب موظف';

  @override
  String get adminEditEmployeeTooltip => 'تعديل الموظف';

  @override
  String get adminDeleteEmployeeTooltip => 'حذف الموظف';

  @override
  String get adminCreateEmployeeDialogTitle => 'إنشاء موظف';

  @override
  String get adminEditEmployeeDialogTitle => 'تعديل الموظف';

  @override
  String get adminNameLabel => 'الاسم';

  @override
  String get adminEmailLabel => 'البريد الإلكتروني';

  @override
  String get adminPasswordLabel => 'كلمة المرور';

  @override
  String adminDeleteEmployeeConfirmTitle(String name) {
    return 'حذف $name؟';
  }

  @override
  String get adminDeleteEmployeeConfirmBody =>
      'لن يتمكن هذا الموظف من تسجيل الدخول بعد الآن.';

  @override
  String get returnsTitle => 'المرتجعات';

  @override
  String get returnsRefreshTooltip => 'تحديث';

  @override
  String get returnsNoSalesAvailable => 'لا توجد مبيعات متاحة.';

  @override
  String get returnsNoReturnsYet => 'لا توجد مرتجعات حتى الآن.';

  @override
  String returnsSaleNumber(int id) {
    return 'عملية البيع رقم $id';
  }

  @override
  String returnsDatePaymentMethod(String date, String method) {
    return '$date • $method';
  }

  @override
  String returnsAvailableCount(int returnable, int total) {
    return 'متاح إرجاع $returnable من أصل $total';
  }

  @override
  String get returnsReturnButton => 'إرجاع';

  @override
  String returnsDialogTitle(String productName) {
    return 'إرجاع $productName';
  }

  @override
  String get returnsQuantityLabel => 'الكمية';

  @override
  String returnsMaxHelper(int max) {
    return 'الحد الأقصى $max';
  }

  @override
  String get returnsReasonLabel => 'السبب';

  @override
  String get returnsReasonDefault => 'إرجاع من العميل';

  @override
  String get returnsConfirmButton => 'تأكيد الإرجاع';

  @override
  String get returnsInvalidQuantity => 'كمية الإرجاع غير صحيحة.';

  @override
  String get returnsRecordedSuccess => 'تم تسجيل الإرجاع واستعادة المخزون.';

  @override
  String returnsHistoryItemTitle(int quantity, String productName) {
    return '$quantity × $productName';
  }

  @override
  String returnsHistoryItemSubtitle(int saleId, String date, String reason) {
    return 'عملية البيع رقم $saleId • $date • $reason';
  }

  @override
  String get salesHistoryTitle => 'عمليات الدفع خلال آخر 60 يومًا';

  @override
  String get salesHistoryRefreshTooltip => 'تحديث المبيعات';

  @override
  String get salesHistoryNoSales => 'لا توجد مبيعات خلال آخر 60 يومًا.';

  @override
  String salesHistoryCheckoutCount(int count) {
    return '$count عملية دفع';
  }

  @override
  String salesHistoryTaxLabel(String tax) {
    return 'الضريبة $tax';
  }

  @override
  String salesHistoryProfitLabel(String profit) {
    return 'الربح $profit';
  }

  @override
  String salesHistorySaleNumberDate(int id, String time) {
    return 'عملية البيع رقم $id • $time';
  }

  @override
  String salesHistorySaleSubtitle(String method, String tax, String profit) {
    return '$method • الضريبة $tax • الربح $profit';
  }

  @override
  String salesHistoryItemQuantityName(int quantity, String productName) {
    return '$quantity × $productName';
  }

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get settingsThemeSection => 'المظهر';

  @override
  String get settingsThemeLight => 'فاتح';

  @override
  String get settingsThemeDark => 'داكن';

  @override
  String get settingsThemeAuto => 'تلقائي';

  @override
  String get settingsLanguageSection => 'اللغة';

  @override
  String get settingsLanguageEnglish => 'الإنجليزية';

  @override
  String get settingsLanguageArabic => 'العربية';

  @override
  String get settingsFontSizeSection => 'حجم الخط';

  @override
  String get settingsFontSizeSmall => 'صغير';

  @override
  String get settingsFontSizeMedium => 'متوسط';

  @override
  String get settingsFontSizeLarge => 'كبير';

  @override
  String get exportSales => 'تقارير المبيعات';

  @override
  String get exportProducts => 'تقارير المنتجات';
}
