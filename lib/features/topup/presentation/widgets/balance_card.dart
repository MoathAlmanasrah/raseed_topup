import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../../core/config/app_constants.dart';
import '../../../../core/l10n/l10n_ext.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/money_formatter.dart';
import '../../domain/entities/dashboard_entity.dart';
import '../../domain/usecases/topup_rules.dart';

class BalanceCard extends StatelessWidget {
  const BalanceCard({super.key, required this.data});

  final DashboardEntity data;

  @override
  Widget build(BuildContext context) {
    final user = data.user;
    final limit = TopUpRules.monthlyLimitFor(user);
    final remainingTotal =
        (AppConstants.totalMonthlyLimit - data.monthlyTotalSpent).clamp(
          0,
          AppConstants.totalMonthlyLimit,
        );
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = context.l10n;

    return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isDark
                  ? const [
                      Color(0xFF16382E),
                      Color(0xFF10241E),
                      Color(0xFF1A2A22),
                    ]
                  : const [
                      Color(0xFF0F7A62),
                      Color(0xFF146B58),
                      Color(0xFF0C5A49),
                    ],
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.emerald.withValues(
                  alpha: isDark ? 0.18 : 0.28,
                ),
                blurRadius: 28,
                offset: const Offset(0, 16),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    l10n.availableBalance,
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(color: Colors.white70),
                  ),
                  const Spacer(),
                  _Badge(
                    label: user.isVerified ? l10n.verified : l10n.unverified,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                MoneyFormatter.format(context, user.balance),
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  color: Colors.white,
                  fontSize: 40,
                ),
              ),
              const SizedBox(height: 22),
              Row(
                children: [
                  Expanded(
                    child: _Meter(
                      label: l10n.monthlyLeft,
                      value: MoneyFormatter.compact(context, remainingTotal),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _Meter(
                      label: l10n.perBeneficiary,
                      value: MoneyFormatter.compact(context, limit),
                    ),
                  ),
                ],
              ),
            ],
          ),
        )
        .animate()
        .fadeIn(duration: 400.ms)
        .slideY(begin: 0.06, curve: Curves.easeOutCubic);
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Text(
        label,
        style: Theme.of(
          context,
        ).textTheme.labelLarge?.copyWith(color: Colors.white, fontSize: 12),
      ),
    );
  }
}

class _Meter extends StatelessWidget {
  const _Meter({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: Colors.white70),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(color: Colors.white),
          ),
        ],
      ),
    );
  }
}
