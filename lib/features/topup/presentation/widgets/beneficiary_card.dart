import 'package:flutter/material.dart';

import '../../../../core/l10n/l10n_ext.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/money_formatter.dart';
import '../../../../core/utils/uae_phone.dart';
import '../../domain/entities/beneficiary_entity.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/topup_rules.dart';

class BeneficiaryCard extends StatelessWidget {
  const BeneficiaryCard({
    super.key,
    required this.beneficiary,
    required this.user,
    required this.onTap,
  });

  final BeneficiaryEntity beneficiary;
  final UserEntity user;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final limit = TopUpRules.monthlyLimitFor(user);
    final progress = (beneficiary.monthlySpent / limit).clamp(0.0, 1.0);
    final theme = Theme.of(context);

    return Semantics(
      button: true,
      child: Material(
        color: theme.cardTheme.color,
        borderRadius: BorderRadius.circular(24),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(24),
          child: Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: theme.dividerColor),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 24,
                      backgroundColor: theme.colorScheme.primary.withValues(
                        alpha: 0.14,
                      ),
                      child: Text(
                        beneficiary.nickname.characters.first.toUpperCase(),
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            beneficiary.nickname,
                            style: theme.textTheme.titleMedium,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            UaePhone.display(beneficiary.phone),
                            style: theme.textTheme.bodySmall,
                            textDirection: TextDirection.ltr,
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.arrow_outward_rounded,
                      color: theme.colorScheme.primary,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                ClipRRect(
                  borderRadius: BorderRadius.circular(99),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 7,
                    backgroundColor: theme.dividerColor,
                    color: progress > 0.85
                        ? AppColors.warning
                        : theme.colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  context.l10n.usedThisMonth(
                    MoneyFormatter.compact(context, beneficiary.monthlySpent),
                    MoneyFormatter.compact(context, limit),
                  ),
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
