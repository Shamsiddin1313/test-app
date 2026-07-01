import 'package:flutter/material.dart';
import 'package:test_project/core/theme/app_colors.dart';
import 'package:test_project/core/theme/app_spacing.dart';
import 'package:test_project/core/theme/app_text_styles.dart';
import 'package:test_project/domain/models/person.dart';

class PayerSelector extends StatelessWidget {
  const PayerSelector({
    super.key,
    required this.people,
    required this.selectedId,
    required this.onSelected,
  });

  final List<PersonModel> people;
  final String? selectedId;
  final ValueChanged<String> onSelected;

  Widget chip(PersonModel person) => ChoiceChip(
    label: Text(person.name),
    selected: selectedId == person.id,
    onSelected: (_) => onSelected(person.id),
    showCheckmark: false,
    selectedColor: AppColors.primary,
    labelStyle: AppTextStyles.body.copyWith(
      color: selectedId == person.id ? Colors.white : AppColors.textPrimary,
    ),
    backgroundColor: AppColors.background,
    side: const BorderSide(color: AppColors.border),
  );

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: AppSpacing.sm,
    runSpacing: AppSpacing.sm,
    children: [for (final person in people) chip(person)],
  );
}
