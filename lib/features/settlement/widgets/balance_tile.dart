import 'package:flutter/material.dart';
import 'package:test_project/core/theme/app_colors.dart';
import 'package:test_project/core/theme/app_spacing.dart';
import 'package:test_project/core/theme/app_text_styles.dart';
import 'package:test_project/core/utils/money_formatter.dart';
import 'package:test_project/core/widgets/app_card.dart';
import 'package:test_project/domain/models/balance.dart';

class BalanceTile extends StatelessWidget {
  const BalanceTile({super.key, required this.balance});

  final BalanceModel balance;

  String get statusLabel {
    if (balance.isCreditor) return 'oladi';
    if (balance.isDebtor) return 'beradi';
    return 'nol';
  }

  Color get amountColor {
    if (balance.isCreditor) return AppColors.positive;
    if (balance.isDebtor) return AppColors.negative;
    return AppColors.textSecondary;
  }

  Widget get name => Text(balance.person.name, style: AppTextStyles.name);

  Widget get status => Text(statusLabel, style: AppTextStyles.caption);

  Widget get amount => Text(
    MoneyFormatter.formatSigned(balance.amount),
    style: AppTextStyles.name.copyWith(color: amountColor),
  );

  Widget get info => Expanded(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        name,
        const SizedBox(height: AppSpacing.xs),
        status,
      ],
    ),
  );

  @override
  Widget build(BuildContext context) => AppCard(
    child: Row(
      children: [
        info,
        const SizedBox(width: AppSpacing.md),
        amount,
      ],
    ),
  );
}
