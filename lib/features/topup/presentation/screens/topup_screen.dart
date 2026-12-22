import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/config/app_constants.dart';
import '../../../../core/config/injection_container.dart';
import '../../../../core/l10n/error_localizer.dart';
import '../../../../core/l10n/l10n_ext.dart';
import '../../../../core/utils/money_formatter.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../core/utils/uae_phone.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/confirm_dialog.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../domain/entities/beneficiary_entity.dart';
import '../../domain/usecases/topup_rules.dart';
import '../bloc/dashboard_bloc.dart';
import '../bloc/topup_cubit.dart';
import '../widgets/amount_chip.dart';
import '../widgets/topup_summary.dart';
import 'success_screen.dart';

class TopUpScreen extends StatelessWidget {
  const TopUpScreen({super.key, required this.beneficiary});

  final BeneficiaryEntity beneficiary;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<TopUpCubit>(),
      child: _TopUpView(beneficiary: beneficiary),
    );
  }
}

class _TopUpView extends StatelessWidget {
  const _TopUpView({required this.beneficiary});

  final BeneficiaryEntity beneficiary;

  @override
  Widget build(BuildContext context) {
    final dashboard = context.watch<DashboardBloc>().state.data;
    final padding = Responsive.pagePadding(context);
    final l10n = context.l10n;

    return AppScaffold(
      title: l10n.topUp,
      body: BlocConsumer<TopUpCubit, TopUpState>(
        listener: (context, state) async {
          if (state.message != null) {
            AppSnackBar.show(
              context,
              ErrorLocalizer.message(l10n, state.message),
            );
          }
          if (state.transaction != null) {
            await Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => SuccessScreen(transaction: state.transaction!),
              ),
            );
            if (context.mounted) Navigator.of(context).pop(true);
          }
        },
        builder: (context, state) {
          return Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: ListView(
                padding: EdgeInsets.fromLTRB(padding, 8, padding, 32),
                children: [
                  Text(
                    beneficiary.nickname,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    UaePhone.display(beneficiary.phone),
                    style: Theme.of(context).textTheme.bodyMedium,
                    textDirection: TextDirection.ltr,
                  ),
                  const SizedBox(height: 8),
                  if (dashboard != null) ...[
                    Text(
                      l10n.balanceAndFee(
                        MoneyFormatter.format(context, dashboard.user.balance),
                        MoneyFormatter.format(context, AppConstants.topUpFee),
                      ),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.remainingLimit(
                        MoneyFormatter.format(
                          context,
                          (TopUpRules.monthlyLimitFor(dashboard.user) -
                                  beneficiary.monthlySpent)
                              .clamp(
                                0,
                                TopUpRules.monthlyLimitFor(dashboard.user),
                              ),
                        ),
                      ),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                  const SizedBox(height: 24),
                  Text(
                    l10n.chooseAmount,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 14),
                  GridView.count(
                    crossAxisCount: Responsive.isCompact(context) ? 3 : 4,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 1.45,
                    children: [
                      for (final amount in AppConstants.topUpOptions)
                        AmountChip(
                          amount: amount,
                          selected: state.amount == amount,
                          onTap: () =>
                              context.read<TopUpCubit>().selectAmount(amount),
                        ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  TopUpSummary(amount: state.amount),
                  const SizedBox(height: 24),
                  PrimaryButton(
                    label: l10n.confirmTopUp,
                    icon: Icons.bolt_rounded,
                    loading: state.isSubmitting,
                    onPressed: dashboard?.isOffline == true
                        ? null
                        : () => _confirmAndSubmit(context, state.amount),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _confirmAndSubmit(BuildContext context, double? amount) async {
    final l10n = context.l10n;
    if (amount == null) {
      context.read<TopUpCubit>().submit(beneficiary.id);
      return;
    }

    final confirmed = await ConfirmDialog.show(
      context: context,
      title: l10n.confirmTopUpTitle,
      message: l10n.confirmTopUpMessage(
        MoneyFormatter.format(context, amount + AppConstants.topUpFee),
        MoneyFormatter.format(context, amount),
        beneficiary.nickname,
      ),
      confirmLabel: l10n.confirmTopUp,
      cancelLabel: l10n.cancel,
    );

    if (confirmed && context.mounted) {
      context.read<TopUpCubit>().submit(beneficiary.id);
    }
  }
}
