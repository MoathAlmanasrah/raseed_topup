import 'package:raseed_topup/l10n/app_localizations.dart';

import '../config/app_error.dart';

class ErrorLocalizer {
  ErrorLocalizer._();

  static String message(AppLocalizations l10n, String? code) {
    switch (code) {
      case AppError.nicknameRequired:
        return l10n.errorNicknameRequired;
      case AppError.nicknameTooShort:
        return l10n.errorNicknameTooShort;
      case AppError.nicknameTooLong:
        return l10n.errorNicknameTooLong;
      case AppError.phoneRequired:
        return l10n.errorPhoneRequired;
      case AppError.phoneInvalid:
        return l10n.errorPhoneInvalid;
      case AppError.maxBeneficiaries:
        return l10n.errorMaxBeneficiaries;
      case AppError.duplicatePhone:
        return l10n.errorDuplicatePhone;
      case AppError.invalidAmount:
        return l10n.errorInvalidAmount;
      case AppError.chooseAmount:
        return l10n.errorChooseAmount;
      case AppError.insufficientBalance:
        return l10n.errorInsufficientBalance;
      case AppError.beneficiaryLimit:
        return l10n.errorBeneficiaryLimit;
      case AppError.totalLimit:
        return l10n.errorTotalLimit;
      case AppError.offlineTopUp:
        return l10n.errorOfflineTopUp;
      case AppError.offlineAction:
        return l10n.errorOfflineAction;
      case AppError.beneficiaryNotFound:
        return l10n.errorBeneficiaryNotFound;
      case AppError.offlineNoCache:
        return l10n.errorOfflineNoCache;
      case AppError.loadFailed:
        return l10n.errorLoadFailed;
      case AppError.addFailed:
        return l10n.errorAddFailed;
      case AppError.topUpFailed:
        return l10n.errorTopUpFailed;
      case AppError.verifyFailed:
        return l10n.errorVerifyFailed;
      default:
        return l10n.errorGeneric;
    }
  }
}
