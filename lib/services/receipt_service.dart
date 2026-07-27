// import 'package:flutter/services.dart';
// import 'package:intl/intl.dart';
// import 'package:pdf/pdf.dart';
// import 'package:pdf/widgets.dart' as pw;
// import 'package:printing/printing.dart';

// import '../controllers/settings_controller.dart';
// import '../l10n/generated/app_localizations.dart';
// import '../models/sale.dart';

// // ─────────────────────────────────────────────────────────────────────────────
// // Thermal receipt dimensions
// // 80 mm wide receipt, height is dynamic (content-driven).
// // 1 mm = 2.8346 pt  →  80 mm ≈ 226.77 pt
// // ─────────────────────────────────────────────────────────────────────────────
// const _receiptWidth = 80.0 * PdfPageFormat.mm;

// // Styling
// const _black = PdfColors.black;
// const _grey = PdfColor.fromInt(0xFF64748B);
// const _lightGrey = PdfColor.fromInt(0xFFE2E8F0);

// class ReceiptService {
//   ReceiptService._();

//   /// Generates an 80 mm thermal receipt for [sale] and sends it directly
//   /// to the default printer via [Printing.layoutPdf] (silent print).
//   ///
//   /// Throws a [ReceiptException] with a user-facing message if the Arabic
//   /// font asset is missing when the app language is Arabic.
//   static Future<void> printReceipt({
//     required Sale sale,
//     required String cashierName,
//     required AppLocalizations l10n,
//     required AppLanguage language,
//   }) async {
//     final fonts = await _loadFonts(language);
//     final isArabic = language == AppLanguage.arabic;
//     final money = NumberFormat.simpleCurrency(locale: isArabic ? 'ar' : 'en');

//     await Printing.layoutPdf(
//       name: 'receipt_${sale.id ?? 0}.pdf',
//       onLayout: (_) async {
//         final doc = pw.Document();

//         doc.addPage(
//           pw.Page(
//             // Thermal paper: fixed width, height auto-fitted to content.
//             pageFormat: PdfPageFormat(
//               _receiptWidth,
//               double.infinity, // will be trimmed to content
//               marginAll: 8 * PdfPageFormat.mm,
//             ),
//             textDirection: isArabic
//                 ? pw.TextDirection.rtl
//                 : pw.TextDirection.ltr,
//             theme: pw.ThemeData.withFont(base: fonts.regular, bold: fonts.bold),
//             build: (ctx) => _buildReceipt(
//               sale: sale,
//               cashierName: cashierName,
//               l10n: l10n,
//               fonts: fonts,
//               money: money,
//               isArabic: isArabic,
//             ),
//           ),
//         );

//         return doc.save();
//       },
//     );
//   }

//   // ─────────────────────────────────────────────────────────────────────────
//   // Receipt layout
//   // ─────────────────────────────────────────────────────────────────────────

//   static pw.Widget _buildReceipt({
//     required Sale sale,
//     required String cashierName,
//     required AppLocalizations l10n,
//     required _Fonts fonts,
//     required NumberFormat money,
//     required bool isArabic,
//   }) {
//     final dateStr = DateFormat('yyyy-MM-dd  HH:mm').format(sale.createdAt);
//     final textAlign = isArabic ? pw.TextAlign.right : pw.TextAlign.left;

//     return pw.Column(
//       crossAxisAlignment: pw.CrossAxisAlignment.stretch,
//       children: [
//         // ── Store name ──────────────────────────────────────────────────
//         pw.Text(
//           'Codra Solutions',
//           textAlign: pw.TextAlign.center,
//           style: pw.TextStyle(font: fonts.bold, fontSize: 14),
//         ),
//         _divider(),

//         // ── Client name placeholder ──────────────────────────────────────
//         pw.Text(
//           l10n.receiptHeaderClientName,
//           textAlign: pw.TextAlign.center,
//           style: pw.TextStyle(font: fonts.bold, fontSize: 16),
//         ),
//         _spacer(4),

//         // ── Sale metadata ────────────────────────────────────────────────
//         _metaRow(
//           label: l10n.receiptHeaderSaleNo,
//           value: '#${sale.id ?? ''}',
//           fonts: fonts,
//           isArabic: isArabic,
//         ),
//         _metaRow(
//           label: l10n.receiptHeaderDate,
//           value: dateStr,
//           fonts: fonts,
//           isArabic: isArabic,
//         ),
//         _metaRow(
//           label: l10n.receiptHeaderCashier,
//           value: cashierName,
//           fonts: fonts,
//           isArabic: isArabic,
//         ),
//         _divider(),

//         // ── Column headers ───────────────────────────────────────────────
//         pw.Row(
//           children: isArabic
//               ? [
//                   _colHeader(
//                     l10n.receiptColTotal,
//                     flex: 2,
//                     fonts: fonts,
//                     align: pw.TextAlign.right,
//                   ),
//                   _colHeader(
//                     l10n.receiptColPrice,
//                     flex: 2,
//                     fonts: fonts,
//                     align: pw.TextAlign.right,
//                   ),
//                   _colHeader(
//                     l10n.receiptColQty,
//                     flex: 1,
//                     fonts: fonts,
//                     align: pw.TextAlign.center,
//                   ),
//                   _colHeader(
//                     l10n.receiptColItem,
//                     flex: 3,
//                     fonts: fonts,
//                     align: pw.TextAlign.right,
//                   ),
//                 ]
//               : [
//                   _colHeader(
//                     l10n.receiptColItem,
//                     flex: 3,
//                     fonts: fonts,
//                     align: pw.TextAlign.left,
//                   ),
//                   _colHeader(
//                     l10n.receiptColQty,
//                     flex: 1,
//                     fonts: fonts,
//                     align: pw.TextAlign.center,
//                   ),
//                   _colHeader(
//                     l10n.receiptColPrice,
//                     flex: 2,
//                     fonts: fonts,
//                     align: pw.TextAlign.right,
//                   ),
//                   _colHeader(
//                     l10n.receiptColTotal,
//                     flex: 2,
//                     fonts: fonts,
//                     align: pw.TextAlign.right,
//                   ),
//                 ],
//         ),
//         _thinDivider(),

//         // ── Line items ───────────────────────────────────────────────────
//         for (final item in sale.items) ...[
//           pw.Row(
//             children: isArabic
//                 ? [
//                     _cell(
//                       money.format(item.lineTotal),
//                       flex: 2,
//                       fonts: fonts,
//                       align: pw.TextAlign.right,
//                     ),
//                     _cell(
//                       money.format(
//                         item.quantity > 0
//                             ? item.lineTotal / item.quantity
//                             : 0.0,
//                       ),
//                       flex: 2,
//                       fonts: fonts,
//                       align: pw.TextAlign.right,
//                     ),
//                     _cell(
//                       '${item.quantity}',
//                       flex: 1,
//                       fonts: fonts,
//                       align: pw.TextAlign.center,
//                     ),
//                     _cell(
//                       item.productName,
//                       flex: 3,
//                       fonts: fonts,
//                       align: pw.TextAlign.right,
//                     ),
//                   ]
//                 : [
//                     _cell(
//                       item.productName,
//                       flex: 3,
//                       fonts: fonts,
//                       align: pw.TextAlign.left,
//                     ),
//                     _cell(
//                       '${item.quantity}',
//                       flex: 1,
//                       fonts: fonts,
//                       align: pw.TextAlign.center,
//                     ),
//                     _cell(
//                       money.format(
//                         item.quantity > 0
//                             ? item.lineTotal / item.quantity
//                             : 0.0,
//                       ),
//                       flex: 2,
//                       fonts: fonts,
//                       align: pw.TextAlign.right,
//                     ),
//                     _cell(
//                       money.format(item.lineTotal),
//                       flex: 2,
//                       fonts: fonts,
//                       align: pw.TextAlign.right,
//                     ),
//                   ],
//           ),
//           _spacer(2),
//         ],

//         _divider(),

//         // ── Subtotal / tax / total ───────────────────────────────────────
//         // sale.subtotal may not be available on all model versions;
//         // derive it from total - tax as a safe fallback.
//         _totalRow(
//           label: l10n.receiptSubtotal,
//           value: money.format(sale.total - sale.tax),
//           fonts: fonts,
//           bold: false,
//           isArabic: isArabic,
//         ),
//         _spacer(2),
//         _totalRow(
//           label: l10n.receiptTax,
//           value: money.format(sale.tax),
//           fonts: fonts,
//           bold: false,
//           isArabic: isArabic,
//         ),
//         _thinDivider(),
//         _totalRow(
//           label: l10n.receiptTotal,
//           value: money.format(sale.total),
//           fonts: fonts,
//           bold: true,
//           isArabic: isArabic,
//         ),
//         _divider(),

//         // ── Thank-you ────────────────────────────────────────────────────
//         pw.Text(
//           l10n.receiptThankYou,
//           textAlign: pw.TextAlign.center,
//           style: pw.TextStyle(font: fonts.regular, fontSize: 9, color: _grey),
//         ),
//         _spacer(8),
//       ],
//     );
//   }

//   // ─────────────────────────────────────────────────────────────────────────
//   // Small layout helpers
//   // ─────────────────────────────────────────────────────────────────────────

//   static pw.Widget _divider() => pw.Padding(
//     padding: const pw.EdgeInsets.symmetric(vertical: 4),
//     child: pw.Divider(color: _black, thickness: 0.8),
//   );

//   static pw.Widget _thinDivider() => pw.Padding(
//     padding: const pw.EdgeInsets.symmetric(vertical: 2),
//     child: pw.Divider(color: _lightGrey, thickness: 0.5),
//   );

//   static pw.Widget _spacer(double h) => pw.SizedBox(height: h);

//   static pw.Widget _metaRow({
//     required String label,
//     required String value,
//     required _Fonts fonts,
//     required bool isArabic,
//   }) {
//     final children = [
//       pw.Text(
//         label,
//         style: pw.TextStyle(font: fonts.bold, fontSize: 8, color: _grey),
//       ),
//       pw.Text(value, style: pw.TextStyle(font: fonts.regular, fontSize: 8)),
//     ];
//     return pw.Padding(
//       padding: const pw.EdgeInsets.symmetric(vertical: 1),
//       child: pw.Row(
//         mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//         children: isArabic ? children.reversed.toList() : children,
//       ),
//     );
//   }

//   static pw.Widget _colHeader(
//     String text, {
//     required int flex,
//     required _Fonts fonts,
//     required pw.TextAlign align,
//   }) => pw.Expanded(
//     flex: flex,
//     child: pw.Text(
//       text,
//       textAlign: align,
//       style: pw.TextStyle(font: fonts.bold, fontSize: 8),
//     ),
//   );

//   static pw.Widget _cell(
//     String text, {
//     required int flex,
//     required _Fonts fonts,
//     required pw.TextAlign align,
//   }) => pw.Expanded(
//     flex: flex,
//     child: pw.Text(
//       text,
//       textAlign: align,
//       style: pw.TextStyle(font: fonts.regular, fontSize: 8),
//       maxLines: 2,
//     ),
//   );

//   static pw.Widget _totalRow({
//     required String label,
//     required String value,
//     required _Fonts fonts,
//     required bool bold,
//     required bool isArabic,
//   }) {
//     final style = pw.TextStyle(
//       font: bold ? fonts.bold : fonts.regular,
//       fontSize: bold ? 11 : 9,
//     );
//     final children = [
//       pw.Text(label, style: style),
//       pw.Text(value, style: style),
//     ];
//     return pw.Row(
//       mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//       children: isArabic ? children.reversed.toList() : children,
//     );
//   }

//   // ─────────────────────────────────────────────────────────────────────────
//   // Font loading — same logic as PdfExportService
//   // ─────────────────────────────────────────────────────────────────────────

//   static Future<_Fonts> _loadFonts(AppLanguage language) async {
//     if (language == AppLanguage.arabic) {
//       try {
//         final regular = pw.Font.ttf(
//           await rootBundle.load('assets/fonts/Cairo-Regular.ttf'),
//         );
//         final bold = pw.Font.ttf(
//           await rootBundle.load('assets/fonts/Cairo-Bold.ttf'),
//         );
//         return _Fonts(regular: regular, bold: bold);
//       } catch (_) {
//         throw ReceiptException(
//           'Arabic font files not found.\n'
//           'Please download Cairo-Regular.ttf and Cairo-Bold.ttf from\n'
//           'https://fonts.google.com/specimen/Cairo\n'
//           'and place them in assets/fonts/ in your project root.',
//         );
//       }
//     } else {
//       return _Fonts(
//         regular: pw.Font.helvetica(),
//         bold: pw.Font.helveticaBold(),
//       );
//     }
//   }
// }

// // ─────────────────────────────────────────────────────────────────────────────
// // Supporting types
// // ─────────────────────────────────────────────────────────────────────────────

// class _Fonts {
//   const _Fonts({required this.regular, required this.bold});
//   final pw.Font regular;
//   final pw.Font bold;
// }

// class ReceiptException implements Exception {
//   const ReceiptException(this.message);
//   final String message;
//   @override
//   String toString() => message;
// }
