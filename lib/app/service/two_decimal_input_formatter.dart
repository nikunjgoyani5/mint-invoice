import 'package:flutter/services.dart';

class TwoDecimalInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    String newText = newValue.text;

    // Apply the regular expression to allow only digits and a single decimal point
    newText = FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*'))
        .formatEditUpdate(oldValue, newValue)
        .text;

    // If text starts with 0 and is not a decimal number (e.g. "05"), remove the leading 0
    if (newText.startsWith('0') && newText.length > 1 && newText[1] != '.') {
      newText = newText.substring(1);
    }

    // If the text starts with a decimal point, prepend 0
    if (newText.startsWith('.')) {
      newText = '0$newText';
    }

    // Ensure only one decimal point exists
    int decimalCount = newText.split('.').length - 1;
    if (decimalCount > 1) {
      newText = oldValue.text;
    }

    // Limit two digits after the decimal point
    if (newText.contains('.') && newText.split('.')[1].length > 2) {
      newText = oldValue.text;
    }

    return TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(offset: newText.length),
    );
  }

  /*
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    String newText = newValue.text;

    // If text starts with 0 or a decimal point, correct it
    if (newText.startsWith('0') && newText.length > 1 && newText[1] != '.') {
      newText = newText.substring(1);
    }

    // If the text starts with a decimal point, prepend 0
    if (newText.startsWith('.')) {
      newText = '0$newText';
    }

    // Ensure only one decimal point exists
    int decimalCount = newText.split('.').length - 1;
    if (decimalCount > 1) {
      newText = oldValue.text;
    }

    // Limit two digits after the decimal point
    if (newText.contains('.') && newText.split('.')[1].length > 2) {
      newText = oldValue.text;
    }

    return TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(offset: newText.length),
    );
  }*/
}
