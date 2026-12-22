// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'رصيد';

  @override
  String get currency => 'درهم';

  @override
  String get cancel => 'إلغاء';

  @override
  String get confirmTopUpTitle => 'تأكيد الشحن';

  @override
  String confirmTopUpMessage(String total, String amount, String name) {
    return 'سيتم خصم $total لإضافة $amount إلى $name؟';
  }

  @override
  String get welcomeBack => 'أهلاً بعودتك';

  @override
  String get availableBalance => 'الرصيد المتاح';

  @override
  String get verified => 'موثّق';

  @override
  String get unverified => 'غير موثّق';

  @override
  String get monthlyLeft => 'المتبقي هذا الشهر';

  @override
  String get perBeneficiary => 'لكل مستفيد';

  @override
  String get beneficiaries => 'المستفيدون';

  @override
  String get recentTopUps => 'آخر عمليات الشحن';

  @override
  String get addBeneficiary => 'إضافة مستفيد';

  @override
  String get noBeneficiaries =>
      'لا يوجد مستفيدون بعد. أضف رقماً إماراتياً لتبدأ الشحن.';

  @override
  String get noTopUps => 'لا توجد عمليات شحن بعد.';

  @override
  String get offlineBanner => 'أنت غير متصل. يتم عرض آخر أرصدة محفوظة.';

  @override
  String get tryAgain => 'إعادة المحاولة';

  @override
  String usedThisMonth(String spent, String limit) {
    return 'تم استخدام $spent من $limit هذا الشهر';
  }

  @override
  String feeLabel(String amount) {
    return 'الرسوم $amount';
  }

  @override
  String get newBeneficiary => 'مستفيد جديد';

  @override
  String get saveUaeNumber => 'احفظ رقماً إماراتياً';

  @override
  String get beneficiaryHint =>
      'يمكنك حفظ 5 مستفيدين كحد أقصى. اللقب لا يتجاوز 20 حرفاً.';

  @override
  String get nickname => 'اللقب';

  @override
  String get nicknameHint => 'اتصالاتي';

  @override
  String get uaeMobile => 'رقم الموبايل الإماراتي';

  @override
  String get uaeMobileHint => '050 123 4567';

  @override
  String get saveBeneficiary => 'حفظ المستفيد';

  @override
  String get topUp => 'شحن الرصيد';

  @override
  String get chooseAmount => 'اختر المبلغ';

  @override
  String balanceAndFee(String balance, String fee) {
    return 'الرصيد $balance  ·  الرسوم $fee';
  }

  @override
  String get topUpAmount => 'مبلغ الشحن';

  @override
  String get serviceFee => 'رسوم الخدمة';

  @override
  String get totalCharge => 'الإجمالي';

  @override
  String get confirmTopUp => 'تأكيد الشحن';

  @override
  String get topUpSuccessful => 'تم الشحن بنجاح';

  @override
  String topUpSuccessMessage(String amount, String name) {
    return 'تمت إضافة $amount إلى $name.';
  }

  @override
  String feeCharged(String amount) {
    return 'الرسوم المخصومة: $amount';
  }

  @override
  String get backToHome => 'العودة للرئيسية';

  @override
  String get settings => 'الإعدادات';

  @override
  String get openSettings => 'فتح الإعدادات';

  @override
  String get themeToggle => 'تبديل المظهر';

  @override
  String remainingLimit(String amount) {
    return 'المتبقي هذا الشهر $amount';
  }

  @override
  String get language => 'اللغة';

  @override
  String get english => 'English';

  @override
  String get arabic => 'العربية';

  @override
  String get appearance => 'المظهر';

  @override
  String get themeSystem => 'النظام';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get demoControls => 'تحكم تجريبي';

  @override
  String get verificationHint =>
      'حالة التوثيق تأتي من ميزة أخرى. استخدم هذا المفتاح لمعاينة الحدين الشهريين.';

  @override
  String get verifiedAccount => 'حساب موثّق';

  @override
  String get verifiedLimit => 'الحد الشهري 1,000 درهم لكل مستفيد';

  @override
  String get unverifiedLimit => 'الحد الشهري 500 درهم لكل مستفيد';

  @override
  String get errorNicknameRequired => 'اللقب مطلوب.';

  @override
  String get errorNicknameTooShort => 'اللقب يجب أن يكون حرفين على الأقل.';

  @override
  String get errorNicknameTooLong => 'اللقب لا يمكن أن يتجاوز 20 حرفاً.';

  @override
  String get errorPhoneRequired => 'رقم الهاتف مطلوب.';

  @override
  String get errorPhoneInvalid =>
      'أدخل رقم موبايل إماراتي صحيح، مثل 050 123 4567.';

  @override
  String get errorMaxBeneficiaries => 'يمكنك إضافة 5 مستفيدين نشطين كحد أقصى.';

  @override
  String get errorDuplicatePhone => 'هذا الرقم محفوظ مسبقاً كمستفيد.';

  @override
  String get errorInvalidAmount => 'يرجى اختيار مبلغ شحن صالح.';

  @override
  String get errorChooseAmount => 'اختر مبلغ الشحن أولاً.';

  @override
  String get errorInsufficientBalance =>
      'الرصيد غير كافٍ. يجب أن يغطي المبلغ ورسوم 3 دراهم.';

  @override
  String get errorBeneficiaryLimit => 'وصل هذا المستفيد إلى الحد الشهري للشحن.';

  @override
  String get errorTotalLimit => 'وصلت إلى الحد الشهري الإجمالي وهو 3,000 درهم.';

  @override
  String get errorOfflineTopUp => 'الشحن يحتاج اتصالاً بالإنترنت.';

  @override
  String get errorOfflineAction => 'هذا الإجراء يحتاج اتصالاً بالإنترنت.';

  @override
  String get errorBeneficiaryNotFound => 'المستفيد غير موجود.';

  @override
  String get errorOfflineNoCache => 'أنت غير متصل ولا توجد بيانات محفوظة بعد.';

  @override
  String get errorLoadFailed => 'تعذر تحميل بيانات الشحن.';

  @override
  String get errorAddFailed => 'تعذر إضافة هذا المستفيد.';

  @override
  String get errorTopUpFailed => 'تعذر إكمال عملية الشحن.';

  @override
  String get errorVerifyFailed => 'تعذر تحديث حالة التوثيق.';

  @override
  String get errorGeneric => 'حدث خطأ. حاول مرة أخرى.';
}
