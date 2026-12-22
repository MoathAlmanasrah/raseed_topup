import 'package:flutter_test/flutter_test.dart';
import 'package:raseed_topup/core/utils/uae_phone.dart';

void main() {
  test('normalizes local UAE numbers', () {
    expect(UaePhone.normalize('0501234567'), '+971501234567');
    expect(UaePhone.normalize('+971 55 987 6543'), '+971559876543');
  });

  test('rejects invalid numbers', () {
    expect(UaePhone.isValid('041234567'), isFalse);
    expect(UaePhone.isValid('12345'), isFalse);
    expect(UaePhone.isValid('050123456789999'), isFalse);
  });

  test('phone formatter blocks extra digits', () {
    final formatter = UaePhoneInputFormatter();
    final result = formatter.formatEditUpdate(
      TextEditingValue.empty,
      const TextEditingValue(text: '050123456789999999'),
    );
    expect(UaePhone.digitsOnly(result.text).length, 10);
  });

  test('phone formatter accepts 00971 international numbers', () {
    final formatter = UaePhoneInputFormatter();
    final result = formatter.formatEditUpdate(
      TextEditingValue.empty,
      const TextEditingValue(text: '00971501234567'),
    );
    expect(UaePhone.normalize(result.text), '+971501234567');
  });
}
