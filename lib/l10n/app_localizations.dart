import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Raseed'**
  String get appName;

  /// No description provided for @currency.
  ///
  /// In en, this message translates to:
  /// **'AED'**
  String get currency;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @confirmTopUpTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm top-up'**
  String get confirmTopUpTitle;

  /// No description provided for @confirmTopUpMessage.
  ///
  /// In en, this message translates to:
  /// **'Charge {total} to add {amount} to {name}?'**
  String confirmTopUpMessage(String total, String amount, String name);

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get welcomeBack;

  /// No description provided for @availableBalance.
  ///
  /// In en, this message translates to:
  /// **'Available balance'**
  String get availableBalance;

  /// No description provided for @verified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get verified;

  /// No description provided for @unverified.
  ///
  /// In en, this message translates to:
  /// **'Unverified'**
  String get unverified;

  /// No description provided for @monthlyLeft.
  ///
  /// In en, this message translates to:
  /// **'Monthly left'**
  String get monthlyLeft;

  /// No description provided for @perBeneficiary.
  ///
  /// In en, this message translates to:
  /// **'Per beneficiary'**
  String get perBeneficiary;

  /// No description provided for @beneficiaries.
  ///
  /// In en, this message translates to:
  /// **'Beneficiaries'**
  String get beneficiaries;

  /// No description provided for @recentTopUps.
  ///
  /// In en, this message translates to:
  /// **'Recent top-ups'**
  String get recentTopUps;

  /// No description provided for @addBeneficiary.
  ///
  /// In en, this message translates to:
  /// **'Add beneficiary'**
  String get addBeneficiary;

  /// No description provided for @noBeneficiaries.
  ///
  /// In en, this message translates to:
  /// **'No beneficiaries yet. Add a UAE number to start topping up.'**
  String get noBeneficiaries;

  /// No description provided for @noTopUps.
  ///
  /// In en, this message translates to:
  /// **'No top-ups yet.'**
  String get noTopUps;

  /// No description provided for @offlineBanner.
  ///
  /// In en, this message translates to:
  /// **'You are offline. Showing the last saved balances.'**
  String get offlineBanner;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @usedThisMonth.
  ///
  /// In en, this message translates to:
  /// **'{spent} of {limit} used this month'**
  String usedThisMonth(String spent, String limit);

  /// No description provided for @feeLabel.
  ///
  /// In en, this message translates to:
  /// **'Fee {amount}'**
  String feeLabel(String amount);

  /// No description provided for @newBeneficiary.
  ///
  /// In en, this message translates to:
  /// **'New beneficiary'**
  String get newBeneficiary;

  /// No description provided for @saveUaeNumber.
  ///
  /// In en, this message translates to:
  /// **'Save a UAE number'**
  String get saveUaeNumber;

  /// No description provided for @beneficiaryHint.
  ///
  /// In en, this message translates to:
  /// **'You can keep up to 5 active beneficiaries. Nicknames are limited to 20 characters.'**
  String get beneficiaryHint;

  /// No description provided for @nickname.
  ///
  /// In en, this message translates to:
  /// **'Nickname'**
  String get nickname;

  /// No description provided for @nicknameHint.
  ///
  /// In en, this message translates to:
  /// **'My Etisalat'**
  String get nicknameHint;

  /// No description provided for @uaeMobile.
  ///
  /// In en, this message translates to:
  /// **'UAE mobile number'**
  String get uaeMobile;

  /// No description provided for @uaeMobileHint.
  ///
  /// In en, this message translates to:
  /// **'050 123 4567'**
  String get uaeMobileHint;

  /// No description provided for @saveBeneficiary.
  ///
  /// In en, this message translates to:
  /// **'Save beneficiary'**
  String get saveBeneficiary;

  /// No description provided for @topUp.
  ///
  /// In en, this message translates to:
  /// **'Top up'**
  String get topUp;

  /// No description provided for @chooseAmount.
  ///
  /// In en, this message translates to:
  /// **'Choose amount'**
  String get chooseAmount;

  /// No description provided for @balanceAndFee.
  ///
  /// In en, this message translates to:
  /// **'Balance {balance}  ·  Fee {fee}'**
  String balanceAndFee(String balance, String fee);

  /// No description provided for @topUpAmount.
  ///
  /// In en, this message translates to:
  /// **'Top-up amount'**
  String get topUpAmount;

  /// No description provided for @serviceFee.
  ///
  /// In en, this message translates to:
  /// **'Service fee'**
  String get serviceFee;

  /// No description provided for @totalCharge.
  ///
  /// In en, this message translates to:
  /// **'Total charge'**
  String get totalCharge;

  /// No description provided for @confirmTopUp.
  ///
  /// In en, this message translates to:
  /// **'Confirm top-up'**
  String get confirmTopUp;

  /// No description provided for @topUpSuccessful.
  ///
  /// In en, this message translates to:
  /// **'Top-up successful'**
  String get topUpSuccessful;

  /// No description provided for @topUpSuccessMessage.
  ///
  /// In en, this message translates to:
  /// **'{amount} was added to {name}.'**
  String topUpSuccessMessage(String amount, String name);

  /// No description provided for @feeCharged.
  ///
  /// In en, this message translates to:
  /// **'Fee charged: {amount}'**
  String feeCharged(String amount);

  /// No description provided for @backToHome.
  ///
  /// In en, this message translates to:
  /// **'Back to home'**
  String get backToHome;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @openSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get openSettings;

  /// No description provided for @themeToggle.
  ///
  /// In en, this message translates to:
  /// **'Toggle theme'**
  String get themeToggle;

  /// No description provided for @remainingLimit.
  ///
  /// In en, this message translates to:
  /// **'{amount} left this month'**
  String remainingLimit(String amount);

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get arabic;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @demoControls.
  ///
  /// In en, this message translates to:
  /// **'Demo controls'**
  String get demoControls;

  /// No description provided for @verificationHint.
  ///
  /// In en, this message translates to:
  /// **'Verification is owned by another feature. Use this switch to preview both monthly limits.'**
  String get verificationHint;

  /// No description provided for @verifiedAccount.
  ///
  /// In en, this message translates to:
  /// **'Verified account'**
  String get verifiedAccount;

  /// No description provided for @verifiedLimit.
  ///
  /// In en, this message translates to:
  /// **'Monthly limit AED 1,000 per beneficiary'**
  String get verifiedLimit;

  /// No description provided for @unverifiedLimit.
  ///
  /// In en, this message translates to:
  /// **'Monthly limit AED 500 per beneficiary'**
  String get unverifiedLimit;

  /// No description provided for @errorNicknameRequired.
  ///
  /// In en, this message translates to:
  /// **'Nickname is required.'**
  String get errorNicknameRequired;

  /// No description provided for @errorNicknameTooShort.
  ///
  /// In en, this message translates to:
  /// **'Nickname must be at least 2 characters.'**
  String get errorNicknameTooShort;

  /// No description provided for @errorNicknameTooLong.
  ///
  /// In en, this message translates to:
  /// **'Nickname cannot exceed 20 characters.'**
  String get errorNicknameTooLong;

  /// No description provided for @errorPhoneRequired.
  ///
  /// In en, this message translates to:
  /// **'Phone number is required.'**
  String get errorPhoneRequired;

  /// No description provided for @errorPhoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid UAE mobile number, for example 050 123 4567.'**
  String get errorPhoneInvalid;

  /// No description provided for @errorMaxBeneficiaries.
  ///
  /// In en, this message translates to:
  /// **'You can add a maximum of 5 active beneficiaries.'**
  String get errorMaxBeneficiaries;

  /// No description provided for @errorDuplicatePhone.
  ///
  /// In en, this message translates to:
  /// **'This phone number is already saved as a beneficiary.'**
  String get errorDuplicatePhone;

  /// No description provided for @errorInvalidAmount.
  ///
  /// In en, this message translates to:
  /// **'Please choose a valid top-up amount.'**
  String get errorInvalidAmount;

  /// No description provided for @errorChooseAmount.
  ///
  /// In en, this message translates to:
  /// **'Choose a top-up amount first.'**
  String get errorChooseAmount;

  /// No description provided for @errorInsufficientBalance.
  ///
  /// In en, this message translates to:
  /// **'Insufficient balance. The amount and AED 3 fee must fit in your balance.'**
  String get errorInsufficientBalance;

  /// No description provided for @errorBeneficiaryLimit.
  ///
  /// In en, this message translates to:
  /// **'This beneficiary reached the monthly top-up limit.'**
  String get errorBeneficiaryLimit;

  /// No description provided for @errorTotalLimit.
  ///
  /// In en, this message translates to:
  /// **'You reached the monthly total limit of AED 3,000.'**
  String get errorTotalLimit;

  /// No description provided for @errorOfflineTopUp.
  ///
  /// In en, this message translates to:
  /// **'Top-up needs an internet connection.'**
  String get errorOfflineTopUp;

  /// No description provided for @errorOfflineAction.
  ///
  /// In en, this message translates to:
  /// **'This action needs an internet connection.'**
  String get errorOfflineAction;

  /// No description provided for @errorBeneficiaryNotFound.
  ///
  /// In en, this message translates to:
  /// **'Beneficiary not found.'**
  String get errorBeneficiaryNotFound;

  /// No description provided for @errorOfflineNoCache.
  ///
  /// In en, this message translates to:
  /// **'You are offline and no saved data is available yet.'**
  String get errorOfflineNoCache;

  /// No description provided for @errorLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to load your top-up data.'**
  String get errorLoadFailed;

  /// No description provided for @errorAddFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to add this beneficiary.'**
  String get errorAddFailed;

  /// No description provided for @errorTopUpFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to complete this top-up.'**
  String get errorTopUpFailed;

  /// No description provided for @errorVerifyFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to update verification status.'**
  String get errorVerifyFailed;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errorGeneric;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
