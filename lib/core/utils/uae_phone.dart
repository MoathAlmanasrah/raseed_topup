import 'package:flutter/services.dart';

import '../config/app_constants.dart';

class UaePhone {
  UaePhone._();

  static final RegExp _localPattern = RegExp(r'^05[024568]\d{7}$');

  static String digitsOnly(String input) => input.replaceAll(RegExp(r'\D'), '');

  static bool isValid(String input) => normalize(input) != null;

  static String? normalize(String input) {
    var digits = digitsOnly(input);
    if (digits.startsWith('00971')) {
      digits = digits.substring(2);
    }
    if (digits.startsWith('971')) {
      digits = '0${digits.substring(3)}';
    }
    if (digits.length == 9 && digits.startsWith('5')) {
      digits = '0$digits';
    }
    if (_localPattern.hasMatch(digits)) {
      return '+971${digits.substring(1)}';
    }
    return null;
  }

  static String display(String phone) {
    final normalized = normalize(phone) ?? phone;
    final digits = digitsOnly(normalized);
    if (digits.length >= 12 && digits.startsWith('971')) {
      final local = digits.substring(3);
      return '+971 ${local.substring(0, 2)} ${local.substring(2, 5)} ${local.substring(5)}';
    }
    return phone;
  }
}

class UaePhoneInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final raw = newValue.text;
    final hasPlus = raw.trimLeft().startsWith('+');
    var digits = UaePhone.digitsOnly(raw);
    if (digits.startsWith('00971')) {
      digits = digits.substring(2);
    }

    final maxDigits = digits.startsWith('971') || hasPlus
        ? AppConstants.maxPhoneDigits
        : AppConstants.localPhoneDigits;
    if (digits.length > maxDigits) {
      digits = digits.substring(0, maxDigits);
    }

    final formatted = _format(digits, hasPlus: hasPlus);
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }

  String _format(String digits, {required bool hasPlus}) {
    if (digits.isEmpty) return hasPlus ? '+' : '';

    if (digits.startsWith('971')) {
      final local = digits.substring(3);
      final buffer = StringBuffer('+971');
      if (local.isNotEmpty) {
        buffer.write(' ${local.substring(0, local.length.clamp(0, 2))}');
      }
      if (local.length > 2) {
        buffer.write(' ${local.substring(2, local.length.clamp(2, 5))}');
      }
      if (local.length > 5) {
        buffer.write(' ${local.substring(5)}');
      }
      return buffer.toString();
    }

    final buffer = StringBuffer();
    if (digits.isNotEmpty) {
      buffer.write(digits.substring(0, digits.length.clamp(0, 3)));
    }
    if (digits.length > 3) {
      buffer.write(' ${digits.substring(3, digits.length.clamp(3, 6))}');
    }
    if (digits.length > 6) {
      buffer.write(' ${digits.substring(6)}');
    }
    return buffer.toString();
  }
}
