import 'dart:ui' as ui;

import '../../exports.dart';

String moneyFormatter(var amount) {
  if (double.tryParse(amount.toString())!.isNegative == false) {
    num? money = num.tryParse(amount.toString());
    if (money != null && money.isNegative == false) {
      return NumberFormat.currency(
        locale: ui.window.locale.toString(),
        symbol: '',
      ).format(amount);
    } else {
      return amount.toString();
    }
  } else {
    return amount.toString();
  }
}
