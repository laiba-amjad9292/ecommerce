import 'package:flutter/services.dart';

class InputFormatter {
  // Allows only alphabets (a-z, A-Z)
  static final TextInputFormatter onlyAlphabets =
      FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z]'));

  // Allows only numbers (0-9)
  static final TextInputFormatter onlyNumbers =
      FilteringTextInputFormatter.digitsOnly;

  // Allows only alphabets and numbers (a-z, A-Z, 0-9)
  static final TextInputFormatter onlyAlphanumeric =
      FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9]'));

  // Allows only letters, numbers, and spaces
  static final TextInputFormatter onlyAlphanumericWithSpace =
      FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9 ]'));

  // Allows only lowercase letters
  static final TextInputFormatter onlyLowerCase =
      FilteringTextInputFormatter.allow(RegExp(r'[a-z]'));

  // Allows only uppercase letters
  static final TextInputFormatter onlyUpperCase =
      FilteringTextInputFormatter.allow(RegExp(r'[A-Z]'));

  // Allows only letters and spaces
  static final TextInputFormatter onlyAlphabetsWithSpace =
      FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z ]'));

  // Restricts input to a specific length
  static TextInputFormatter maxLength(int maxLength) {
    return LengthLimitingTextInputFormatter(maxLength);
  }

  // Converts input to uppercase
  static final TextInputFormatter toUpperCase = TextInputFormatter.withFunction(
    (oldValue, newValue) => TextEditingValue(
      text: newValue.text.toUpperCase(),
      selection: newValue.selection,
    ),
  );

  // Converts input to lowercase
  static final TextInputFormatter toLowerCase = TextInputFormatter.withFunction(
    (oldValue, newValue) => TextEditingValue(
      text: newValue.text.toLowerCase(),
      selection: newValue.selection,
    ),
  );
}
