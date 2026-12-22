import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../../core/l10n/l10n_ext.dart';
import '../../../../core/utils/money_formatter.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../domain/entities/transaction_entity.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key, required this.transaction});

  final TransactionEntity transaction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    return AppScaffold(
      safeArea: true,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 92,
                  height: 92,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary.withValues(alpha: 0.14),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.check_rounded,
                    size: 48,
                    color: theme.colorScheme.primary,
                  ),
                ).animate().scale(duration: 420.ms, curve: Curves.easeOutBack),
                const SizedBox(height: 24),
                Text(
                  l10n.topUpSuccessful,
                  style: theme.textTheme.headlineSmall,
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.topUpSuccessMessage(
                    MoneyFormatter.format(context, transaction.amount),
                    transaction.beneficiaryName,
                  ),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.feeCharged(
                    MoneyFormatter.format(context, transaction.fee),
                  ),
                  style: theme.textTheme.bodySmall,
                ),
                const SizedBox(height: 32),
                PrimaryButton(
                  label: l10n.backToHome,
                  onPressed: () => Navigator.of(context).pop(true),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
