import 'package:intl/intl.dart';

class Formater {
  static formatPrice(double price) => '\$ ${price.toStringAsFixed(2)}';
  static formatDateToString(DateTime date) => DateFormat.yMMMd().format(date);
  static stringToDate(String date) =>
      DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS").parse(date);
  static monthDateFormate(DateTime date) => DateFormat('M/yyyy').format(date);
}
