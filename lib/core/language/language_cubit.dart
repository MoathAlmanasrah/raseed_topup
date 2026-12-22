import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../config/app_constants.dart';

class LanguageState extends Equatable {
  const LanguageState(this.locale);

  final Locale locale;

  bool get isArabic => locale.languageCode == 'ar';

  @override
  List<Object> get props => [locale];
}

class LanguageCubit extends Cubit<LanguageState> {
  LanguageCubit(this._prefs) : super(LanguageState(_read(_prefs)));

  final SharedPreferences _prefs;

  static Locale _read(SharedPreferences prefs) {
    final saved = prefs.getString(AppConstants.languageKey);
    if (saved == 'ar' || saved == 'en') {
      return Locale(saved!);
    }
    final device =
        WidgetsBinding.instance.platformDispatcher.locale.languageCode;
    return Locale(device == 'ar' ? 'ar' : 'en');
  }

  Future<void> setLanguage(String languageCode) async {
    final locale = Locale(languageCode == 'ar' ? 'ar' : 'en');
    emit(LanguageState(locale));
    await _prefs.setString(AppConstants.languageKey, locale.languageCode);
  }
}
