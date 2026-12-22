import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/language/language_cubit.dart';
import '../../../../core/l10n/error_localizer.dart';
import '../../../../core/l10n/l10n_ext.dart';
import '../../../../core/theme/theme_cubit.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../bloc/dashboard_bloc.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final padding = Responsive.pagePadding(context);
    final l10n = context.l10n;
    return AppScaffold(
      title: l10n.settings,
      body: BlocListener<DashboardBloc, DashboardState>(
        listenWhen: (previous, current) =>
            current.message != null &&
            current.status != DashboardStatus.failure,
        listener: (context, state) {
          AppSnackBar.show(
            context,
            ErrorLocalizer.message(l10n, state.message),
          );
        },
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              padding: EdgeInsets.fromLTRB(padding, 8, padding, 32),
              children: [
                Text(
                  l10n.language,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                BlocBuilder<LanguageCubit, LanguageState>(
                  builder: (context, state) {
                    return SegmentedButton<String>(
                      segments: [
                        ButtonSegment(value: 'en', label: Text(l10n.english)),
                        ButtonSegment(
                          value: 'ar',
                          label: Text(l10n.arabic, style: GoogleFonts.cairo()),
                        ),
                      ],
                      selected: {state.locale.languageCode},
                      onSelectionChanged: (value) => context
                          .read<LanguageCubit>()
                          .setLanguage(value.first),
                    );
                  },
                ),
                const SizedBox(height: 28),
                Text(
                  l10n.appearance,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                BlocBuilder<ThemeCubit, ThemeState>(
                  builder: (context, state) {
                    return SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: SegmentedButton<ThemeMode>(
                        segments: [
                          ButtonSegment(
                            value: ThemeMode.system,
                            label: Text(l10n.themeSystem),
                          ),
                          ButtonSegment(
                            value: ThemeMode.light,
                            label: Text(l10n.themeLight),
                          ),
                          ButtonSegment(
                            value: ThemeMode.dark,
                            label: Text(l10n.themeDark),
                          ),
                        ],
                        selected: {state.mode},
                        onSelectionChanged: (value) =>
                            context.read<ThemeCubit>().setMode(value.first),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 28),
                Text(
                  l10n.demoControls,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.verificationHint,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 12),
                BlocBuilder<DashboardBloc, DashboardState>(
                  builder: (context, state) {
                    final verified = state.data?.user.isVerified ?? false;
                    final offline = state.data?.isOffline == true;
                    final busy = state.status == DashboardStatus.loading;
                    return SwitchListTile.adaptive(
                      contentPadding: EdgeInsets.zero,
                      title: Text(l10n.verifiedAccount),
                      subtitle: Text(
                        offline
                            ? l10n.errorOfflineAction
                            : verified
                            ? l10n.verifiedLimit
                            : l10n.unverifiedLimit,
                      ),
                      value: verified,
                      onChanged: offline || busy
                          ? null
                          : (value) => context.read<DashboardBloc>().add(
                              DashboardVerificationToggled(value),
                            ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
