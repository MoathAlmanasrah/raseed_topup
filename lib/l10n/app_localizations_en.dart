// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Raseed';

  @override
  String get currency => 'AED';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirmTopUpTitle => 'Confirm top-up';

  @override
  String confirmTopUpMessage(String total, String amount, String name) {
    return 'Charge $total to add $amount to $name?';
  }

  @override
  String get welcomeBack => 'Welcome back';

  @override
  String get availableBalance => 'Available balance';

  @override
  String get verified => 'Verified';

  @override
  String get unverified => 'Unverified';

  @override
  String get monthlyLeft => 'Monthly left';

  @override
  String get perBeneficiary => 'Per beneficiary';

  @override
  String get beneficiaries => 'Beneficiaries';

  @override
  String get recentTopUps => 'Recent top-ups';

  @override
  String get addBeneficiary => 'Add beneficiary';

  @override
  String get noBeneficiaries =>
      'No beneficiaries yet. Add a UAE number to start topping up.';

  @override
  String get noTopUps => 'No top-ups yet.';

  @override
  String get offlineBanner =>
      'You are offline. Showing the last saved balances.';

  @override
  String get tryAgain => 'Try again';

  @override
  String usedThisMonth(String spent, String limit) {
    return '$spent of $limit used this month';
  }

  @override
  String feeLabel(String amount) {
    return 'Fee $amount';
  }

  @override
  String get newBeneficiary => 'New beneficiary';

  @override
  String get saveUaeNumber => 'Save a UAE number';

  @override
  String get beneficiaryHint =>
      'You can keep up to 5 active beneficiaries. Nicknames are limited to 20 characters.';

  @override
  String get nickname => 'Nickname';

  @override
  String get nicknameHint => 'My Etisalat';

  @override
  String get uaeMobile => 'UAE mobile number';

  @override
  String get uaeMobileHint => '050 123 4567';

  @override
  String get saveBeneficiary => 'Save beneficiary';

  @override
  String get topUp => 'Top up';

  @override
  String get chooseAmount => 'Choose amount';

  @override
  String balanceAndFee(String balance, String fee) {
    return 'Balance $balance  ·  Fee $fee';
  }

  @override
  String get topUpAmount => 'Top-up amount';

  @override
  String get serviceFee => 'Service fee';

  @override
  String get totalCharge => 'Total charge';

  @override
  String get confirmTopUp => 'Confirm top-up';

  @override
  String get topUpSuccessful => 'Top-up successful';

  @override
  String topUpSuccessMessage(String amount, String name) {
    return '$amount was added to $name.';
  }

  @override
  String feeCharged(String amount) {
    return 'Fee charged: $amount';
  }

  @override
  String get backToHome => 'Back to home';

  @override
  String get settings => 'Settings';

  @override
  String get openSettings => 'Open settings';

  @override
  String get themeToggle => 'Toggle theme';

  @override
  String remainingLimit(String amount) {
    return '$amount left this month';
  }

  @override
  String get language => 'Language';

  @override
  String get english => 'English';

  @override
  String get arabic => 'العربية';

  @override
  String get appearance => 'Appearance';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get demoControls => 'Demo controls';

  @override
  String get verificationHint =>
      'Verification is owned by another feature. Use this switch to preview both monthly limits.';

  @override
  String get verifiedAccount => 'Verified account';

  @override
  String get verifiedLimit => 'Monthly limit AED 1,000 per beneficiary';

  @override
  String get unverifiedLimit => 'Monthly limit AED 500 per beneficiary';

  @override
  String get errorNicknameRequired => 'Nickname is required.';

  @override
  String get errorNicknameTooShort => 'Nickname must be at least 2 characters.';

  @override
  String get errorNicknameTooLong => 'Nickname cannot exceed 20 characters.';

  @override
  String get errorPhoneRequired => 'Phone number is required.';

  @override
  String get errorPhoneInvalid =>
      'Enter a valid UAE mobile number, for example 050 123 4567.';

  @override
  String get errorMaxBeneficiaries =>
      'You can add a maximum of 5 active beneficiaries.';

  @override
  String get errorDuplicatePhone =>
      'This phone number is already saved as a beneficiary.';

  @override
  String get errorInvalidAmount => 'Please choose a valid top-up amount.';

  @override
  String get errorChooseAmount => 'Choose a top-up amount first.';

  @override
  String get errorInsufficientBalance =>
      'Insufficient balance. The amount and AED 3 fee must fit in your balance.';

  @override
  String get errorBeneficiaryLimit =>
      'This beneficiary reached the monthly top-up limit.';

  @override
  String get errorTotalLimit =>
      'You reached the monthly total limit of AED 3,000.';

  @override
  String get errorOfflineTopUp => 'Top-up needs an internet connection.';

  @override
  String get errorOfflineAction => 'This action needs an internet connection.';

  @override
  String get errorBeneficiaryNotFound => 'Beneficiary not found.';

  @override
  String get errorOfflineNoCache =>
      'You are offline and no saved data is available yet.';

  @override
  String get errorLoadFailed => 'Unable to load your top-up data.';

  @override
  String get errorAddFailed => 'Unable to add this beneficiary.';

  @override
  String get errorTopUpFailed => 'Unable to complete this top-up.';

  @override
  String get errorVerifyFailed => 'Unable to update verification status.';

  @override
  String get errorGeneric => 'Something went wrong. Please try again.';
}
