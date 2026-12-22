import '../../../../core/config/app_constants.dart';
import '../../../../core/config/app_error.dart';
import '../entities/beneficiary_entity.dart';
import '../entities/user_entity.dart';

class TopUpRules {
  TopUpRules._();

  static double monthlyLimitFor(UserEntity user) {
    return user.isVerified
        ? AppConstants.verifiedMonthlyLimit
        : AppConstants.unverifiedMonthlyLimit;
  }

  static String? validateNickname(String nickname) {
    final value = nickname.trim();
    if (value.isEmpty) return AppError.nicknameRequired;
    if (value.length < AppConstants.minNicknameLength) {
      return AppError.nicknameTooShort;
    }
    if (value.length > AppConstants.maxNicknameLength) {
      return AppError.nicknameTooLong;
    }
    return null;
  }

  static String? validateTopUp({
    required UserEntity user,
    required BeneficiaryEntity beneficiary,
    required double amount,
    required double monthlyTotalSpent,
  }) {
    if (!AppConstants.topUpOptions.contains(amount)) {
      return AppError.invalidAmount;
    }

    final totalCharge = amount + AppConstants.topUpFee;
    if (totalCharge > user.balance) {
      return AppError.insufficientBalance;
    }

    final beneficiaryLimit = monthlyLimitFor(user);
    if (beneficiary.monthlySpent + amount > beneficiaryLimit) {
      return AppError.beneficiaryLimit;
    }

    if (monthlyTotalSpent + amount > AppConstants.totalMonthlyLimit) {
      return AppError.totalLimit;
    }

    return null;
  }
}
