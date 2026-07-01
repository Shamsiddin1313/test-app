import 'package:flutter/material.dart';
import 'package:test_project/core/theme/app_colors.dart';
import 'package:test_project/core/theme/app_spacing.dart';
import 'package:test_project/core/theme/app_text_styles.dart';

class EmptyExpenses extends StatelessWidget {
  const EmptyExpenses({super.key});

  Widget get icon => const Icon(
    Icons.receipt_long_outlined,
    size: 56,
    color: AppColors.textSecondary,
  );

  Widget get title => Text('Hali xarajat yo\'q', style: AppTextStyles.name);

  Widget get subtitle => Text(
    'Birinchi xarajatni qo\'shish uchun\npastdagi tugmani bosing.',
    textAlign: TextAlign.center,
    style: AppTextStyles.caption,
  );

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          icon,
          const SizedBox(height: AppSpacing.lg),
          title,
          const SizedBox(height: AppSpacing.sm),
          subtitle,
        ],
      ),
    ),
  );
}
