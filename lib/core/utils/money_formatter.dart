import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

import '../l10n/l10n_ext.dart';

class MoneyFormatter {
  MoneyFormatter._();

  static final NumberFormat _format = NumberFormat('#,##0.00');
  static final NumberFormat _compact = NumberFormat('#,##0');

  static String format(BuildContext context, num value) {
    return _join(context, _format.format(value));
  }

  static String compact(BuildContext context, num value) {
    return _join(context, _compact.format(value));
  }

  static String _join(BuildContext context, String amount) {
    final currency = context.l10n.currency;
    final arabic = Localizations.localeOf(context).languageCode == 'ar';
    return arabic ? '$amount $currency' : '$currency $amount';
  }
}
