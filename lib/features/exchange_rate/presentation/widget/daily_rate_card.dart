import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../domain/entities/daily_rate.dart';

class DailyRateCard extends StatelessWidget {
  final DailyRate day;
  const DailyRateCard({super.key, required this.day});

  @override
  Widget build(BuildContext context) {
    final currency = NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');
    final date = DateFormat('dd/MM/yyyy').format(day.date);
    final diff = day.closeDiffPercent;
    final diffColor = diff == null
        ? AppColors.textSecondary
        : diff >= 0
        ? AppColors.positive
        : AppColors.negative;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.divider)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            date,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _kv('OPEN', currency.format(day.open)),
              _kv('HIGH', currency.format(day.high)),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _kv('CLOSE', currency.format(day.close)),
              _kv('LOW', currency.format(day.low)),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Row(
            children: [
              const Text(
                'CLOSE DIFF (%): ',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.textSecondary,
                  fontSize: 12,
                ),
              ),
              Text(
                diff == null ? '—' : '${diff.toStringAsFixed(2)}%',
                style: TextStyle(color: diffColor, fontWeight: FontWeight.bold),
              ),
              if (diff != null)
                Icon(
                  diff >= 0 ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                  color: diffColor,
                  size: 18,
                ),
            ],
          ),
        ],
      ),
    );
  }
}

Widget _kv(String label, String value) {
  return Text.rich(
    TextSpan(
      children: [
        TextSpan(
          text: '$label: ',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.textSecondary,
            fontSize: 12,
          ),
        ),
        TextSpan(
          text: value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    ),
  );
}
