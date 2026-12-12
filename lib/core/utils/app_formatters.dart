import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

abstract final class AppFormatters {
  static String number(BuildContext context, num value) {
    final locale = Localizations.localeOf(context).toLanguageTag();

    return NumberFormat.decimalPattern(locale).format(value);
  }
}
