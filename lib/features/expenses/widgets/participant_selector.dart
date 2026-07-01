import 'package:flutter/material.dart';
import 'package:test_project/core/theme/app_colors.dart';
import 'package:test_project/core/theme/app_spacing.dart';
import 'package:test_project/core/theme/app_text_styles.dart';
import 'package:test_project/domain/models/person.dart';

class ParticipantSelector extends StatelessWidget {
  const ParticipantSelector({
    super.key,
    required this.people,
    required this.selectedIds,
    required this.onToggle,
    required this.onAddPerson,
  });

  final List<PersonModel> people;
  final Set<String> selectedIds;
  final ValueChanged<String> onToggle;
  final VoidCallback onAddPerson;

  Widget chip(PersonModel person) => FilterChip(
    label: Text(person.name),
    selected: selectedIds.contains(person.id),
    onSelected: (_) => onToggle(person.id),
    selectedColor: AppColors.primary.withValues(alpha: 0.12),
    checkmarkColor: AppColors.primary,
    labelStyle: AppTextStyles.body,
    backgroundColor: AppColors.background,
    side: BorderSide(
      color: selectedIds.contains(person.id)
          ? AppColors.primary
          : AppColors.border,
    ),
  );

  Widget get addButton => ActionChip(
    avatar: const Icon(Icons.add, size: 18, color: AppColors.primary),
    label: const Text('A\'zo'),
    onPressed: onAddPerson,
    labelStyle: AppTextStyles.body.copyWith(color: AppColors.primary),
    backgroundColor: AppColors.surface,
    side: const BorderSide(color: AppColors.border),
  );

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: AppSpacing.sm,
    runSpacing: AppSpacing.sm,
    children: [for (final person in people) chip(person), addButton],
  );
}
