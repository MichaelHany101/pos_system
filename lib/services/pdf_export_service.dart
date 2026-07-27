import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../controllers/settings_controller.dart';
import '../l10n/generated/app_localizations.dart';
import '../models/product.dart';
import '../models/sale.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Colours matching the app's primary palette
// ─────────────────────────────────────────────────────────────────────────────
const _primaryColor = PdfColor.fromInt(0xFF213F91);
const _secondaryColor = PdfColor.fromInt(0xFF147DEB);
const _headerBg = PdfColor.fromInt(0xFF213F91);
const _rowAlt = PdfColor.fromInt(0xFFF1F5F9);
const _white = PdfColors.white;
const _black = PdfColors.black;
const _grey = PdfColor.fromInt(0xFF64748B);

// ─────────────────────────────────────────────────────────────────────────────
// PdfExportService
// ─────────────────────────────────────────────────────────────────────────────
class PdfExportService {
  PdfExportService._();

  /// Exports all [products] to a PDF and opens the system share/print sheet.
  ///
  /// Throws a [PdfExportException] with a user-facing message if the Arabic
  /// font asset is missing when the app language is Arabic.
  static Future<void> exportProducts({
    required List<Product> products,
    required AppLocalizations l10n,
    required AppLanguage language,
  }) async {
    final fonts = await _loadFonts(language);
    final isArabic = language == AppLanguage.arabic;
    final money = NumberFormat.simpleCurrency(locale: isArabic ? 'ar' : 'en');

    final doc = pw.Document();
    final now = DateTime.now();
    final dateStr = DateFormat('yyyy-MM-dd HH:mm').format(now);
    final fileName = 'products_${DateFormat('yyyyMMdd_HHmm').format(now)}.pdf';

    doc.addPage(
      pw.MultiPage(
        pageTheme: _pageTheme(fonts, isArabic),
        header: (ctx) => _buildHeader(
          title: l10n.exportPdfTitleProducts,
          subtitle: l10n.exportPdfGeneratedOn(dateStr),
          fonts: fonts,
          isArabic: isArabic,
        ),
        footer: (ctx) => _buildFooter(ctx, fonts, isArabic),
        build: (ctx) => [
          if (products.isEmpty)
            pw.Center(
              child: pw.Text(
                l10n.exportPdfNoProducts,
                style: pw.TextStyle(font: fonts.regular, color: _grey),
              ),
            )
          else
            _buildProductsTable(products, l10n, fonts, money, isArabic),
        ],
      ),
    );

    final bytes = await doc.save();
    await _share(bytes, fileName, l10n.exportPdfTitleProducts);
  }

  /// Exports [sales] (last 60 days) to a PDF and opens the system share sheet.
  static Future<void> exportSales({
    required List<Sale> sales,
    required AppLocalizations l10n,
    required AppLanguage language,
  }) async {
    final fonts = await _loadFonts(language);
    final isArabic = language == AppLanguage.arabic;
    final money = NumberFormat.simpleCurrency(locale: isArabic ? 'ar' : 'en');

    final doc = pw.Document();
    final now = DateTime.now();
    final dateStr = DateFormat('yyyy-MM-dd HH:mm').format(now);
    final fileName = 'sales_${DateFormat('yyyyMMdd_HHmm').format(now)}.pdf';

    doc.addPage(
      pw.MultiPage(
        pageTheme: _pageTheme(fonts, isArabic),
        header: (ctx) => _buildHeader(
          title: l10n.exportPdfTitleSales,
          subtitle: l10n.exportPdfGeneratedOn(dateStr),
          fonts: fonts,
          isArabic: isArabic,
        ),
        footer: (ctx) => _buildFooter(ctx, fonts, isArabic),
        build: (ctx) => [
          if (sales.isEmpty)
            pw.Center(
              child: pw.Text(
                l10n.exportPdfNoSales,
                style: pw.TextStyle(font: fonts.regular, color: _grey),
              ),
            )
          else ...[
            _buildSalesTable(sales, l10n, fonts, money, isArabic),
            pw.SizedBox(height: 16),
            _buildSalesSummary(sales, l10n, fonts, money, isArabic),
          ],
        ],
      ),
    );

    final bytes = await doc.save();
    await _share(bytes, fileName, l10n.exportPdfTitleSales);
  }

  // ───────────────────────────── private helpers ────────────────────────────

  static Future<void> _share(
    Uint8List bytes,
    String fileName,
    String subject,
  ) async {
    await Printing.sharePdf(bytes: bytes, filename: fileName, subject: subject);
  }

  // ── Page theme ─────────────────────────────────────────────────────────────

  static pw.PageTheme _pageTheme(_Fonts fonts, bool isArabic) {
    return pw.PageTheme(
      pageFormat: PdfPageFormat.a4,
      textDirection: isArabic ? pw.TextDirection.rtl : pw.TextDirection.ltr,
      theme: pw.ThemeData.withFont(base: fonts.regular, bold: fonts.bold),
      margin: const pw.EdgeInsets.symmetric(horizontal: 32, vertical: 40),
    );
  }

  // ── Header ─────────────────────────────────────────────────────────────────

  static pw.Widget _buildHeader({
    required String title,
    required String subtitle,
    required _Fonts fonts,
    required bool isArabic,
  }) {
    return pw.Container(
      decoration: const pw.BoxDecoration(
        color: _headerBg,
        borderRadius: pw.BorderRadius.all(pw.Radius.circular(6)),
      ),
      padding: const pw.EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      margin: const pw.EdgeInsets.only(bottom: 16),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Column(
            crossAxisAlignment: isArabic
                ? pw.CrossAxisAlignment.end
                : pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                'Codra Solutions',
                style: pw.TextStyle(
                  font: fonts.bold,
                  fontSize: 10,
                  color: _secondaryColor,
                ),
              ),
              pw.SizedBox(height: 2),
              pw.Text(
                title,
                style: pw.TextStyle(
                  font: fonts.bold,
                  fontSize: 16,
                  color: _white,
                ),
              ),
            ],
          ),
          pw.Text(
            subtitle,
            style: pw.TextStyle(
              font: fonts.regular,
              fontSize: 8,
              color: _white,
            ),
          ),
        ],
      ),
    );
  }

  // ── Footer ─────────────────────────────────────────────────────────────────

  static pw.Widget _buildFooter(pw.Context ctx, _Fonts fonts, bool isArabic) {
    return pw.Container(
      margin: const pw.EdgeInsets.only(top: 8),
      decoration: const pw.BoxDecoration(
        border: pw.Border(top: pw.BorderSide(color: _grey, width: 0.5)),
      ),
      padding: const pw.EdgeInsets.only(top: 4),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(
            'Codra Solutions',
            style: pw.TextStyle(font: fonts.regular, fontSize: 8, color: _grey),
          ),
          pw.Text(
            '${ctx.pageNumber} / ${ctx.pagesCount}',
            style: pw.TextStyle(font: fonts.regular, fontSize: 8, color: _grey),
          ),
        ],
      ),
    );
  }

  // ── Products table ─────────────────────────────────────────────────────────

  static pw.Widget _buildProductsTable(
    List<Product> products,
    AppLocalizations l10n,
    _Fonts fonts,
    NumberFormat money,
    bool isArabic,
  ) {
    // Column definitions: [header key, flex, alignment]
    final columns = [
      (l10n.exportPdfColName, 3, pw.Alignment.centerLeft),
      (l10n.exportPdfColCategory, 2, pw.Alignment.center),
      (l10n.exportPdfColBarcode, 2, pw.Alignment.center),
      (l10n.exportPdfColCost, 1, pw.Alignment.centerRight),
      (l10n.exportPdfColPrice, 1, pw.Alignment.centerRight),
      (l10n.exportPdfColProfit, 1, pw.Alignment.centerRight),
      (l10n.exportPdfColStock, 1, pw.Alignment.center),
    ];

    final rows = products
        .map(
          (p) => [
            p.name,
            p.category,
            p.barcode,
            money.format(p.cost),
            money.format(p.price),
            money.format(p.profit),
            '${p.stock}',
          ],
        )
        .toList();

    return _buildTable(
      columns: columns,
      rows: rows,
      fonts: fonts,
      isArabic: isArabic,
    );
  }

  // ── Sales table ────────────────────────────────────────────────────────────

  static pw.Widget _buildSalesTable(
    List<Sale> sales,
    AppLocalizations l10n,
    _Fonts fonts,
    NumberFormat money,
    bool isArabic,
  ) {
    final columns = [
      (l10n.exportPdfColSaleId, 1, pw.Alignment.center),
      (l10n.exportPdfColDate, 2, pw.Alignment.center),
      (l10n.exportPdfColItems, 1, pw.Alignment.center),
      (l10n.exportPdfColPayment, 1, pw.Alignment.center),
      (l10n.exportPdfColTax, 1, pw.Alignment.centerRight),
      (l10n.exportPdfColProfit, 1, pw.Alignment.centerRight),
      (l10n.exportPdfColTotal, 1, pw.Alignment.centerRight),
    ];

    final fmt = DateFormat('MMM d, yyyy  HH:mm');
    final rows = sales
        .map(
          (s) => [
            '#${s.id ?? ''}',
            fmt.format(s.createdAt),
            '${s.items.length}',
            s.paymentMethod,
            money.format(s.tax),
            money.format(s.profit),
            money.format(s.total),
          ],
        )
        .toList();

    return _buildTable(
      columns: columns,
      rows: rows,
      fonts: fonts,
      isArabic: isArabic,
    );
  }

  // ── Sales summary row ──────────────────────────────────────────────────────

  static pw.Widget _buildSalesSummary(
    List<Sale> sales,
    AppLocalizations l10n,
    _Fonts fonts,
    NumberFormat money,
    bool isArabic,
  ) {
    final totalRevenue = sales.fold(0.0, (s, e) => s + e.total);
    final totalTax = sales.fold(0.0, (s, e) => s + e.tax);
    final totalProfit = sales.fold(0.0, (s, e) => s + e.profit);

    return pw.Container(
      decoration: pw.BoxDecoration(
        color: _primaryColor,
        borderRadius: pw.BorderRadius.circular(4),
      ),
      padding: const pw.EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(
            l10n.exportPdfTotalRow,
            style: pw.TextStyle(font: fonts.bold, fontSize: 10, color: _white),
          ),
          pw.Row(
            children: [
              _summaryCell(
                label: l10n.exportPdfColTax,
                value: money.format(totalTax),
                fonts: fonts,
              ),
              pw.SizedBox(width: 20),
              _summaryCell(
                label: l10n.exportPdfColProfit,
                value: money.format(totalProfit),
                fonts: fonts,
              ),
              pw.SizedBox(width: 20),
              _summaryCell(
                label: l10n.exportPdfColTotal,
                value: money.format(totalRevenue),
                fonts: fonts,
              ),
            ],
          ),
        ],
      ),
    );
  }

  static pw.Widget _summaryCell({
    required String label,
    required String value,
    required _Fonts fonts,
  }) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.end,
      children: [
        pw.Text(
          label,
          style: pw.TextStyle(
            font: fonts.regular,
            fontSize: 7,
            color: _secondaryColor,
          ),
        ),
        pw.Text(
          value,
          style: pw.TextStyle(font: fonts.bold, fontSize: 9, color: _white),
        ),
      ],
    );
  }

  // ── Generic table builder ──────────────────────────────────────────────────

  static pw.Widget _buildTable({
    required List<(String, int, pw.Alignment)> columns,
    required List<List<String>> rows,
    required _Fonts fonts,
    required bool isArabic,
  }) {
    // Reverse column order for RTL so the logical first column appears on right
    final displayCols = isArabic ? columns.reversed.toList() : columns;

    pw.Widget headerCell(String text, pw.Alignment align) {
      return pw.Align(
        alignment: align,
        child: pw.Text(
          text,
          style: pw.TextStyle(font: fonts.bold, fontSize: 8, color: _white),
        ),
      );
    }

    pw.Widget dataCell(String text, pw.Alignment align, bool alt) {
      return pw.Container(
        color: alt ? _rowAlt : _white,
        padding: const pw.EdgeInsets.symmetric(horizontal: 4, vertical: 5),
        child: pw.Align(
          alignment: align,
          child: pw.Text(
            text,
            style: pw.TextStyle(
              font: fonts.regular,
              fontSize: 8,
              color: _black,
            ),
            maxLines: 2,
          ),
        ),
      );
    }

    return pw.Table(
      columnWidths: {
        for (var i = 0; i < displayCols.length; i++)
          i: pw.FlexColumnWidth(displayCols[i].$2.toDouble()),
      },
      border: pw.TableBorder.all(
        color: PdfColor.fromInt(0xFFE2E8F0),
        width: 0.5,
      ),
      children: [
        // Header row
        pw.TableRow(
          decoration: const pw.BoxDecoration(color: _headerBg),
          children: displayCols.map((col) {
            return pw.Padding(
              padding: const pw.EdgeInsets.symmetric(
                horizontal: 4,
                vertical: 6,
              ),
              child: headerCell(col.$1, col.$3),
            );
          }).toList(),
        ),
        // Data rows
        for (var i = 0; i < rows.length; i++)
          pw.TableRow(
            children: (isArabic ? rows[i].reversed.toList() : rows[i])
                .asMap()
                .entries
                .map((e) => dataCell(e.value, displayCols[e.key].$3, i.isOdd))
                .toList(),
          ),
      ],
    );
  }

  // ── Font loading ───────────────────────────────────────────────────────────

  static Future<_Fonts> _loadFonts(AppLanguage language) async {
    if (language == AppLanguage.arabic) {
      // Cairo is an Arabic+Latin bilingual font (OFL license).
      // Download Cairo-Regular.ttf and Cairo-Bold.ttf from Google Fonts
      // and place them in assets/fonts/ in your project root.
      try {
        final regular = pw.Font.ttf(
          await rootBundle.load('assets/fonts/Cairo-Regular.ttf'),
        );
        final bold = pw.Font.ttf(
          await rootBundle.load('assets/fonts/Cairo-Bold.ttf'),
        );
        return _Fonts(regular: regular, bold: bold);
      } catch (_) {
        throw PdfExportException(
          'Arabic font files not found.\n'
          'Please download Cairo-Regular.ttf and Cairo-Bold.ttf from\n'
          'https://fonts.google.com/specimen/Cairo\n'
          'and place them in assets/fonts/ in your project root.',
        );
      }
    } else {
      // For English, Helvetica is built into the pdf package — no asset needed.
      return _Fonts(
        regular: pw.Font.helvetica(),
        bold: pw.Font.helveticaBold(),
      );
    }
  }
}

extension _PdfExportLocalizations on AppLocalizations {
  String get exportPdfTitleProducts => 'Products Export';
  String get exportPdfTitleSales => 'Sales Export';
  String exportPdfGeneratedOn(String date) => 'Generated on $date';
  String get exportPdfNoProducts => 'No products available for export.';
  String get exportPdfNoSales => 'No sales available for export.';
  String get exportPdfColName => 'Name';
  String get exportPdfColCategory => 'Category';
  String get exportPdfColBarcode => 'Barcode';
  String get exportPdfColCost => 'Cost';
  String get exportPdfColPrice => 'Price';
  String get exportPdfColProfit => 'Profit';
  String get exportPdfColStock => 'Stock';
  String get exportPdfColSaleId => 'Sale ID';
  String get exportPdfColDate => 'Date';
  String get exportPdfColItems => 'Items';
  String get exportPdfColPayment => 'Payment';
  String get exportPdfColTax => 'Tax';
  String get exportPdfColTotal => 'Total';
  String get exportPdfTotalRow => 'Totals';
}

// ─────────────────────────────────────────────────────────────────────────────
// Supporting types
// ─────────────────────────────────────────────────────────────────────────────

class _Fonts {
  const _Fonts({required this.regular, required this.bold});
  final pw.Font regular;
  final pw.Font bold;
}

class PdfExportException implements Exception {
  const PdfExportException(this.message);
  final String message;
  @override
  String toString() => message;
}
