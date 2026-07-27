import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../controllers/settings_controller.dart';

/// Returns a [NumberFormat] for the given app language. Arabic uses the
/// 'ar' locale (Arabic-Indic digits, RTL currency placement); English
/// uses 'en'. Call sites that have a [BuildContext] should prefer
/// [moneyFormatterFor] so formatting follows the in-app language toggle
/// rather than the device's system locale.
NumberFormat moneyFormatterForLanguage(AppLanguage language) {
  return NumberFormat.simpleCurrency(
    locale: language == AppLanguage.arabic ? 'ar' : 'en',
  );
}

/// Convenience for widgets with a [BuildContext]: reads the current
/// [SettingsController] language without listening for changes here,
/// since the surrounding widget is expected to already be watching
/// SettingsController (e.g. via context.watch) and will rebuild on its
/// own when the language changes.
NumberFormat moneyFormatterFor(BuildContext context) {
  final settings = context.read<SettingsController>();
  return moneyFormatterForLanguage(settings.language);
}

/// Backwards-compatible default formatter (English/device-independent)
/// for the few call sites that don't have a BuildContext handy, such as
/// top-level helpers. Prefer [moneyFormatterFor] inside widgets so
/// currency formatting follows the in-app language setting.
final moneyFormatter = moneyFormatterForLanguage(AppLanguage.english);

class MoneyText extends StatelessWidget {
  const MoneyText(this.amount, {super.key, this.style, this.textAlign});

  final double amount;
  final TextStyle? style;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    return Text(
      moneyFormatterFor(context).format(amount),
      style: style,
      textAlign: textAlign,
    );
  }
}
