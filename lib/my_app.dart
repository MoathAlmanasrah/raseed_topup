import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:raseed_topup/l10n/app_localizations.dart';

import 'core/config/injection_container.dart';
import 'core/language/language_cubit.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_cubit.dart';
import 'features/topup/presentation/bloc/dashboard_bloc.dart';
import 'features/topup/presentation/screens/home_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<ThemeCubit>()),
        BlocProvider(create: (_) => getIt<LanguageCubit>()),
        BlocProvider(
          create: (_) => getIt<DashboardBloc>()..add(const DashboardStarted()),
        ),
      ],
      child: BlocBuilder<LanguageCubit, LanguageState>(
        builder: (context, languageState) {
          return BlocBuilder<ThemeCubit, ThemeState>(
            builder: (context, themeState) {
              return MaterialApp(
                onGenerateTitle: (context) =>
                    AppLocalizations.of(context).appName,
                debugShowCheckedModeBanner: false,
                locale: languageState.locale,
                supportedLocales: AppLocalizations.supportedLocales,
                localizationsDelegates: const [
                  AppLocalizations.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                theme: AppTheme.light(arabic: languageState.isArabic),
                darkTheme: AppTheme.dark(arabic: languageState.isArabic),
                themeMode: themeState.mode,
                home: const HomeScreen(),
              );
            },
          );
        },
      ),
    );
  }
}
