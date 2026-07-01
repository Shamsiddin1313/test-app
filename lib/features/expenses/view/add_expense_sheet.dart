import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_project/features/expenses/widgets/participant_selector.dart';
import 'package:test_project/features/expenses/widgets/payer_selector.dart';

import 'package:test_project/core/theme/app_colors.dart';
import 'package:test_project/core/theme/app_spacing.dart';
import 'package:test_project/core/theme/app_text_styles.dart';
import 'package:test_project/domain/models/expense.dart';
import 'package:test_project/domain/models/person.dart';
import 'package:test_project/features/expenses/bloc/expenses_bloc.dart';

class AddExpenseSheet extends StatefulWidget {
  const AddExpenseSheet({super.key, this.existing});

  final ExpenseModel? existing;

  bool get isEditing => existing != null;

  @override
  State<AddExpenseSheet> createState() => _AddExpenseSheetState();
}

class _AddExpenseSheetState extends State<AddExpenseSheet> {
  final formKey = GlobalKey<FormState>();
  late final TextEditingController titleController;
  late final TextEditingController amountController;

  String? payerId;
  late Set<String> participantIds;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    titleController = TextEditingController(text: existing?.title ?? '');
    amountController = TextEditingController(
      text: existing != null ? existing.amount.toString() : '',
    );
    payerId = existing?.payerId;
    participantIds = {
      ...existing?.participantIds ??
          context.read<ExpensesBloc>().state.people.map((p) => p.id),
    };
  }

  @override
  void dispose() {
    titleController.dispose();
    amountController.dispose();
    super.dispose();
  }

  void submit() {
    if (!formKey.currentState!.validate()) return;
    if (payerId == null) {
      showError('To\'lovchini tanlang.');
      return;
    }
    if (participantIds.isEmpty) {
      showError('Kamida bitta qatnashchini tanlang.');
      return;
    }

    final bloc = context.read<ExpensesBloc>();
    final title = titleController.text.trim();
    final amount = int.parse(amountController.text.trim());

    final participants = [
      for (final p in bloc.state.people)
        if (participantIds.contains(p.id)) p.id,
    ];

    if (widget.isEditing) {
      bloc.add(
        ExpensesEvent.expenseUpdated(
          widget.existing!.copyWith(
            title: title,
            amount: amount,
            payerId: payerId!,
            participantIds: participants,
          ),
        ),
      );
    } else {
      bloc.add(
        ExpensesEvent.expenseAdded(
          title: title,
          amount: amount,
          payerId: payerId!,
          participantIds: participants,
        ),
      );
    }
    Navigator.of(context).pop();
  }

  void delete() {
    context.read<ExpensesBloc>().add(
      ExpensesEvent.expenseDeleted(widget.existing!.id),
    );
    Navigator.of(context).pop();
  }

  void showError(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> addPerson() async {
    final controller = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text('Yangi a\'zo', style: AppTextStyles.name),
        content: TextField(
          controller: controller,
          autofocus: true,
          style: AppTextStyles.body,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(hintText: 'Ism'),
          onSubmitted: (v) => Navigator.of(dialogContext).pop(v),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Bekor'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(controller.text),
            child: const Text('Qo\'shish'),
          ),
        ],
      ),
    );

    final trimmed = name?.trim() ?? '';
    if (trimmed.isEmpty || !mounted) return;

    final bloc = context.read<ExpensesBloc>();
    final before = bloc.state.people.map((p) => p.id).toSet();
    bloc.add(ExpensesEvent.personAdded(trimmed));

    final added = bloc.state.people.where((p) => !before.contains(p.id));
    if (added.isNotEmpty) {
      setState(() => participantIds.add(added.first.id));
    }
  }

  Widget label(String text) => Padding(
    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
    child: Text(text, style: AppTextStyles.caption),
  );

  Widget get header => Text(
    widget.isEditing ? 'Xarajatni tahrirlash' : 'Yangi xarajat',
    style: AppTextStyles.title,
  );

  Widget get titleField => TextFormField(
    controller: titleController,
    style: AppTextStyles.body,
    textCapitalization: TextCapitalization.sentences,
    decoration: const InputDecoration(hintText: 'Masalan, Kechki ovqat'),
    validator: (v) => (v == null || v.trim().isEmpty) ? 'Nomni kiriting' : null,
  );

  Widget get amountField => TextFormField(
    controller: amountController,
    style: AppTextStyles.body,
    keyboardType: TextInputType.number,
    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
    decoration: const InputDecoration(hintText: '0'),
    validator: (v) {
      final parsed = int.tryParse(v?.trim() ?? '');
      if (parsed == null || parsed <= 0) {
        return 'To\'g\'ri summa kiriting';
      }
      return null;
    },
  );

  Widget payerField(List<PersonModel> people) => PayerSelector(
    people: people,
    selectedId: payerId,
    onSelected: (id) => setState(() => payerId = id),
  );

  Widget participantsField(List<PersonModel> people) => ParticipantSelector(
    people: people,
    selectedIds: participantIds,
    onToggle: (id) => setState(() {
      if (!participantIds.remove(id)) participantIds.add(id);
    }),
    onAddPerson: addPerson,
  );

  Widget get submitButton => ElevatedButton(
    onPressed: submit,
    child: Text(widget.isEditing ? 'Saqlash' : 'Qo\'shish'),
  );

  Widget get deleteButton => TextButton(
    onPressed: delete,
    child: const Text(
      'O\'chirish',
      style: TextStyle(color: AppColors.negative),
    ),
  );

  Widget form(List<PersonModel> people) => Form(
    key: formKey,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        header,
        const SizedBox(height: AppSpacing.xl),
        label('Nom'),
        titleField,
        const SizedBox(height: AppSpacing.lg),
        label('Summa (so\'m)'),
        amountField,
        const SizedBox(height: AppSpacing.lg),
        label('To\'lovchi'),
        payerField(people),
        const SizedBox(height: AppSpacing.lg),
        label('Qatnashchilar'),
        participantsField(people),
        const SizedBox(height: AppSpacing.xl),
        submitButton,
        if (widget.isEditing) ...[
          const SizedBox(height: AppSpacing.sm),
          deleteButton,
        ],
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    final people = context.watch<ExpensesBloc>().state.people;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: Container(
        decoration: const BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: form(people),
          ),
        ),
      ),
    );
  }
}
