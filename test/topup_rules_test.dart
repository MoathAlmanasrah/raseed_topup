import 'package:flutter_test/flutter_test.dart';
import 'package:raseed_topup/core/config/app_error.dart';
import 'package:raseed_topup/features/topup/domain/entities/beneficiary_entity.dart';
import 'package:raseed_topup/features/topup/domain/entities/user_entity.dart';
import 'package:raseed_topup/features/topup/domain/usecases/topup_rules.dart';

void main() {
  const verifiedUser = UserEntity(
    id: '1',
    name: 'Layan',
    balance: 200,
    isVerified: true,
  );
  const unverifiedUser = UserEntity(
    id: '1',
    name: 'Layan',
    balance: 200,
    isVerified: false,
  );
  const beneficiary = BeneficiaryEntity(
    id: 'b1',
    nickname: 'Mine',
    phone: '+971501234567',
    monthlySpent: 480,
  );

  test('empty nickname is rejected', () {
    expect(TopUpRules.validateNickname('   '), AppError.nicknameRequired);
  });

  test('nickname longer than 20 characters is rejected', () {
    expect(
      TopUpRules.validateNickname('This nickname is way too long'),
      AppError.nicknameTooLong,
    );
  });

  test('short nickname is rejected', () {
    expect(TopUpRules.validateNickname('A'), AppError.nicknameTooShort);
  });

  test('top-up fails when balance cannot cover amount plus fee', () {
    const poorUser = UserEntity(
      id: '1',
      name: 'Layan',
      balance: 10,
      isVerified: true,
    );
    final error = TopUpRules.validateTopUp(
      user: poorUser,
      beneficiary: beneficiary,
      amount: 10,
      monthlyTotalSpent: 0,
    );
    expect(error, AppError.insufficientBalance);
  });

  test('unverified user cannot exceed AED 500 per beneficiary', () {
    final error = TopUpRules.validateTopUp(
      user: unverifiedUser,
      beneficiary: beneficiary,
      amount: 30,
      monthlyTotalSpent: 480,
    );
    expect(error, AppError.beneficiaryLimit);
  });

  test('verified user can top up within AED 1,000', () {
    final error = TopUpRules.validateTopUp(
      user: verifiedUser,
      beneficiary: beneficiary,
      amount: 30,
      monthlyTotalSpent: 480,
    );
    expect(error, isNull);
  });

  test('all beneficiaries together cannot exceed AED 3,000', () {
    final error = TopUpRules.validateTopUp(
      user: verifiedUser,
      beneficiary: const BeneficiaryEntity(
        id: 'b1',
        nickname: 'Mine',
        phone: '+971501234567',
        monthlySpent: 0,
      ),
      amount: 50,
      monthlyTotalSpent: 2980,
    );
    expect(error, AppError.totalLimit);
  });
}
