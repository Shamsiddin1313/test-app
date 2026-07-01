import 'package:flutter/material.dart';
import 'package:test_project/core/theme/app_colors.dart';
import 'package:test_project/core/theme/app_spacing.dart';
import 'package:test_project/core/theme/app_text_styles.dart';
import 'package:test_project/core/utils/money_formatter.dart';
import 'package:test_project/core/widgets/app_card.dart';
import 'package:test_project/domain/models/settlement.dart';

class SettlementTile extends StatelessWidget {
  const SettlementTile({super.key, required this.settlement});

  final SettlementModel settlement;

  Widget get direction => Expanded(
    child: Text(
      '${settlement.from.name} → ${settlement.to.name}',
      style: AppTextStyles.name.copyWith(color: AppColors.primary),
    ),
  );

  Widget get amount =>
      Text(MoneyFormatter.format(settlement.amount), style: AppTextStyles.name);

  @override
  Widget build(BuildContext context) => AppCard(
    padding: const EdgeInsets.symmetric(
      horizontal: AppSpacing.lg,
      vertical: AppSpacing.md,
    ),
    child: Row(
      children: [
        direction,
        const SizedBox(width: AppSpacing.md),
        amount,
      ],
    ),
  );
}
