class AppError {
  AppError._();

  static const nicknameRequired = 'nickname_required';
  static const nicknameTooShort = 'nickname_too_short';
  static const nicknameTooLong = 'nickname_too_long';
  static const phoneRequired = 'phone_required';
  static const phoneInvalid = 'phone_invalid';
  static const maxBeneficiaries = 'max_beneficiaries';
  static const duplicatePhone = 'duplicate_phone';
  static const invalidAmount = 'invalid_amount';
  static const chooseAmount = 'choose_amount';
  static const insufficientBalance = 'insufficient_balance';
  static const beneficiaryLimit = 'beneficiary_limit';
  static const totalLimit = 'total_limit';
  static const offlineTopUp = 'offline_topup';
  static const offlineAction = 'offline_action';
  static const beneficiaryNotFound = 'beneficiary_not_found';
  static const offlineNoCache = 'offline_no_cache';
  static const loadFailed = 'load_failed';
  static const addFailed = 'add_failed';
  static const topUpFailed = 'topup_failed';
  static const verifyFailed = 'verify_failed';
  static const generic = 'generic';
}
