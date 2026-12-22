import 'package:flutter/material.dart';

import '../../../../core/config/app_constants.dart';
import '../../../../core/l10n/l10n_ext.dart';
import '../../../../core/utils/money_formatter.dart';

class TopUpSummary extends StatelessWidget {
  const TopUpSummary({super.key, required this.amount});

  final double? amount;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final fee = AppConstants.topUpFee;
    final total = (amount ?? 0) + fee;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: theme.cardTheme.color,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: theme.dividerColor),
      ),
      child: Column(
        children: [
          _SummaryRow(
            label: l10n.topUpAmount,
            value: amount == null
                ? '—'
                : MoneyFormatter.format(context, amount!),
          ),
          const SizedBox(height: 10),
          _SummaryRow(
            label: l10n.serviceFee,
            value: MoneyFormatter.format(context, fee),
          ),
          const Divider(height: 24),
          _SummaryRow(
            label: l10n.totalCharge,
            value: amount == null ? '—' : MoneyFormatter.format(context, total),
            bold: true,
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.bold = false,
  });

  final String label;
  final String value;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    final style = bold
        ? Theme.of(context).textTheme.titleMedium
        : Theme.of(context).textTheme.bodyMedium;
    return Row(
      children: [
        Expanded(
          child: Text(label, style: Theme.of(context).textTheme.bodyMedium),
        ),
        Text(value, style: style),
      ],
    );
  }
}
