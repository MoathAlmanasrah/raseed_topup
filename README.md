# Raseed

UAE mobile top-up app. You can add beneficiaries, pick a recharge amount, and confirm the payment.

## Setup

Flutter 3.44+ / Dart 3.12+.

```bash
flutter pub get
flutter run
```

There is no real backend. User data comes from a mocked Dio client, so the app runs locally.

For a phone, connect the device and run `flutter run`. Internet permission is already added on Android.

```bash
flutter build apk --debug
```

English and Arabic can be changed from Settings. Arabic uses RTL.

To start from the demo account again, clear the app data or reinstall.

## Tests

```bash
flutter test
```

## Project structure

```
lib/
  core/          theme, DI, network helpers, shared widgets
  features/topup/
    data/        models, mock API, repository
    domain/      entities, use cases, rules
    presentation/ screens, widgets, Bloc/Cubit
  l10n/          English and Arabic strings
```

State is handled with `flutter_bloc`. Dependencies are registered with `get_it`.

## Assumptions

- Verification is a field on the user. Settings has a switch to try verified and unverified limits.
- Each top-up adds a 3 AED fee on top of the selected amount.
- Monthly limits count the recharged amount only, not the fee.
- Limits reset at the start of each calendar month.
- A top-up is allowed only if amount + fee is less than or equal to the current balance.
- UAE numbers can be entered as `05XXXXXXXX` or `+9715XXXXXXXX`. They are stored as `+9715XXXXXXXX`.
- Max 5 beneficiaries. Nickname max 20 characters.
- Top-up amounts: 5, 10, 20, 30, 50, 75, 100 AED.
- Unverified users: 500 AED per beneficiary per month.
- Verified users: 1,000 AED per beneficiary per month.
- Total for all beneficiaries: 3,000 AED per month.
- If the device is offline, the last saved dashboard is shown. Adding a beneficiary or topping up needs a connection.

## Demo account

- Name: Layan Al Mansoori
- Verified: yes
- Balance: 1,280 AED
- Beneficiaries: My Etisalat, Office Du
