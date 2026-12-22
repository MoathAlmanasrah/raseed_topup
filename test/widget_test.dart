import 'package:flutter_test/flutter_test.dart';
import 'package:raseed_topup/core/config/app_constants.dart';

void main() {
  test('top-up options match the required amounts', () {
    expect(AppConstants.topUpOptions, [5, 10, 20, 30, 50, 75, 100]);
    expect(AppConstants.maxBeneficiaries, 5);
    expect(AppConstants.topUpFee, 3);
  });
}
