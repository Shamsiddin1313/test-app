import 'package:flutter/material.dart';

import 'package:test_project/core/theme/app_colors.dart';
import 'package:test_project/core/theme/app_spacing.dart';
import 'package:test_project/core/theme/app_text_styles.dart';
import 'package:test_project/core/utils/money_formatter.dart';
import 'package:test_project/core/widgets/app_card.dart';
import 'package:test_project/domain/models/expense.dart';

class ExpenseTile extends StatelessWidget {
  const ExpenseTile({
    super.key,
    required this.expense,
    required this.payerName,
    this.onTap,
  });

  final ExpenseModel expense;
  final String payerName;
  final VoidCallback? onTap;

  Widget get title => Text(expense.title, style: AppTextStyles.name);

  Widget get subtitle => Text(
    '$payerName to\'ladi · ${expense.participantCount} kishi',
    style: AppTextStyles.caption,
  );

  Widget get amount => Text(
    MoneyFormatter.format(expense.amount),
    style: AppTextStyles.name.copyWith(color: AppColors.textPrimary),
  );

  Widget get info => Expanded(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        title,
        const SizedBox(height: AppSpacing.xs),
        subtitle,
      ],
    ),
  );

  @override
  Widget build(BuildContext context) => AppCard(
    onTap: onTap,
    child: Row(
      children: [
        info,
        const SizedBox(width: AppSpacing.md),
        amount,
      ],
    ),
  );
}
