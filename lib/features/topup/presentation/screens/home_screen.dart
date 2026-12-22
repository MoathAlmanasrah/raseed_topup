import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/config/app_constants.dart';
import '../../../../core/l10n/error_localizer.dart';
import '../../../../core/l10n/l10n_ext.dart';
import '../../../../core/theme/theme_cubit.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/app_icon_button.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../core/widgets/status_banner.dart';
import '../../domain/entities/beneficiary_entity.dart';
import '../../domain/entities/dashboard_entity.dart';
import '../bloc/dashboard_bloc.dart';
import '../widgets/balance_card.dart';
import '../widgets/beneficiary_card.dart';
import '../widgets/transaction_tile.dart';
import 'add_beneficiary_screen.dart';
import 'settings_screen.dart';
import 'topup_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppScaffold(
      safeArea: true,
      floatingActionButton: BlocBuilder<DashboardBloc, DashboardState>(
        builder: (context, state) {
          final count = state.data?.beneficiaries.length ?? 0;
          return FloatingActionButton.extended(
            onPressed: () {
              if (state.data?.isOffline == true) {
                AppSnackBar.show(context, l10n.errorOfflineAction);
                return;
              }
              if (count >= AppConstants.maxBeneficiaries) {
                AppSnackBar.show(context, l10n.errorMaxBeneficiaries);
                return;
              }
              _openAdd(context);
            },
            icon: const Icon(Icons.add_rounded),
            label: Text(l10n.addBeneficiary),
          );
        },
      ),
      body: BlocConsumer<DashboardBloc, DashboardState>(
        listenWhen: (previous, current) =>
            current.status == DashboardStatus.failure &&
            current.message != null &&
            current.data != null,
        listener: (context, state) {
          AppSnackBar.show(
            context,
            ErrorLocalizer.message(l10n, state.message),
          );
        },
        builder: (context, state) {
          if (state.status == DashboardStatus.loading && state.data == null) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.status == DashboardStatus.failure && state.data == null) {
            return ErrorView(
              message: ErrorLocalizer.message(l10n, state.message),
              actionLabel: l10n.tryAgain,
              onRetry: () =>
                  context.read<DashboardBloc>().add(const DashboardStarted()),
            );
          }
          final data = state.data;
          if (data == null) return const SizedBox.shrink();
          return RefreshIndicator(
            onRefresh: () async =>
                context.read<DashboardBloc>().add(const DashboardRefreshed()),
            child: Responsive.isCompact(context)
                ? _CompactHome(data: data)
                : _WideHome(data: data),
          );
        },
      ),
    );
  }

  Future<void> _openAdd(BuildContext context) async {
    final added = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => const AddBeneficiaryScreen()),
    );
    if (added == true && context.mounted) {
      context.read<DashboardBloc>().add(const DashboardRefreshed());
    }
  }
}

class _CompactHome extends StatelessWidget {
  const _CompactHome({required this.data});

  final DashboardEntity data;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ListView(
      padding: EdgeInsets.fromLTRB(
        Responsive.pagePadding(context),
        12,
        Responsive.pagePadding(context),
        120,
      ),
      children: [
        _Header(name: data.user.name),
        const SizedBox(height: 18),
        if (data.isOffline) ...[
          StatusBanner(message: l10n.offlineBanner),
          const SizedBox(height: 14),
        ],
        BalanceCard(data: data),
        const SizedBox(height: 28),
        SectionHeader(title: l10n.beneficiaries),
        const SizedBox(height: 12),
        ..._beneficiaryCards(context, data),
        const SizedBox(height: 28),
        SectionHeader(title: l10n.recentTopUps),
        const SizedBox(height: 12),
        ..._transactions(context, data),
      ],
    );
  }
}

class _WideHome extends StatelessWidget {
  const _WideHome({required this.data});

  final DashboardEntity data;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: Responsive.maxContentWidth),
        child: ListView(
          padding: EdgeInsets.fromLTRB(
            Responsive.pagePadding(context),
            18,
            Responsive.pagePadding(context),
            100,
          ),
          children: [
            _Header(name: data.user.name),
            const SizedBox(height: 22),
            if (data.isOffline) ...[
              StatusBanner(message: l10n.offlineBanner),
              const SizedBox(height: 14),
            ],
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 5, child: BalanceCard(data: data)),
                const SizedBox(width: 20),
                Expanded(
                  flex: 6,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SectionHeader(title: l10n.recentTopUps),
                      const SizedBox(height: 12),
                      ..._transactions(context, data),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 28),
            SectionHeader(title: l10n.beneficiaries),
            const SizedBox(height: 12),
            ..._wideBeneficiaryRows(context, data),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(context.l10n.welcomeBack, style: theme.textTheme.bodySmall),
              Text(
                name.split(' ').first,
                style: theme.textTheme.headlineMedium,
              ),
            ],
          ),
        ),
        AppIconButton(
          tooltip: context.l10n.themeToggle,
          onPressed: () => context.read<ThemeCubit>().toggle(),
          icon: Theme.of(context).brightness == Brightness.dark
              ? Icons.light_mode_rounded
              : Icons.dark_mode_rounded,
        ),
        const SizedBox(width: 8),
        AppIconButton(
          tooltip: context.l10n.openSettings,
          onPressed: () => Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (_) => const SettingsScreen())),
          icon: Icons.tune_rounded,
        ),
      ],
    );
  }
}

List<Widget> _wideBeneficiaryRows(BuildContext context, DashboardEntity data) {
  if (data.beneficiaries.isEmpty) {
    return [
      EmptyState(
        message: context.l10n.noBeneficiaries,
        icon: Icons.people_outline_rounded,
      ),
    ];
  }

  final rows = <Widget>[];
  for (var i = 0; i < data.beneficiaries.length; i += 2) {
    final left = data.beneficiaries[i];
    final right = i + 1 < data.beneficiaries.length
        ? data.beneficiaries[i + 1]
        : null;
    rows.add(
      Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: BeneficiaryCard(
                beneficiary: left,
                user: data.user,
                onTap: () => _openTopUp(context, left),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: right == null
                  ? const SizedBox.shrink()
                  : BeneficiaryCard(
                      beneficiary: right,
                      user: data.user,
                      onTap: () => _openTopUp(context, right),
                    ),
            ),
          ],
        ),
      ),
    );
  }
  return rows;
}

List<Widget> _beneficiaryCards(BuildContext context, DashboardEntity data) {
  if (data.beneficiaries.isEmpty) {
    return [
      EmptyState(
        message: context.l10n.noBeneficiaries,
        icon: Icons.people_outline_rounded,
      ),
    ];
  }
  return [
    for (final item in data.beneficiaries) ...[
      BeneficiaryCard(
        beneficiary: item,
        user: data.user,
        onTap: () => _openTopUp(context, item),
      ),
      const SizedBox(height: 12),
    ],
  ];
}

List<Widget> _transactions(BuildContext context, DashboardEntity data) {
  if (data.transactions.isEmpty) {
    return [
      EmptyState(
        message: context.l10n.noTopUps,
        icon: Icons.receipt_long_outlined,
      ),
    ];
  }
  return [
    for (final item in data.transactions.take(6)) ...[
      TransactionTile(transaction: item),
      const SizedBox(height: 10),
    ],
  ];
}

Future<void> _openTopUp(
  BuildContext context,
  BeneficiaryEntity beneficiary,
) async {
  final done = await Navigator.of(context).push<bool>(
    MaterialPageRoute(builder: (_) => TopUpScreen(beneficiary: beneficiary)),
  );
  if (done == true && context.mounted) {
    context.read<DashboardBloc>().add(const DashboardRefreshed());
  }
}
