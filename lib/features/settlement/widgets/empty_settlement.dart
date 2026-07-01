import 'package:flutter/material.dart';
import 'package:test_project/core/theme/app_spacing.dart';
import 'package:test_project/core/theme/app_text_styles.dart';

class EmptySettlement extends StatelessWidget {
  const EmptySettlement({super.key});

  Widget get message => Text(
    'Xarajat qo\'shilgach,\nhisob-kitob shu yerda ko\'rinadi.',
    textAlign: TextAlign.center,
    style: AppTextStyles.caption,
  );

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: message,
    ),
  );
}
