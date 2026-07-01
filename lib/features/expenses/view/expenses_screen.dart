import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:test_project/core/theme/app_spacing.dart';
import 'package:test_project/features/expenses/bloc/expenses_bloc.dart';
import 'package:test_project/features/expenses/widgets/empty_expenses.dart';
import 'package:test_project/features/expenses/widgets/expense_tile.dart';
import 'package:test_project/features/expenses/view/add_expense_sheet.dart';

class ExpensesScreen extends StatelessWidget {
  const ExpensesScreen({super.key});

  Future<void> openAddSheet(BuildContext context) => showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => BlocProvider.value(
      value: context.read<ExpensesBloc>(),
      child: const AddExpenseSheet(),
    ),
  );

  Future<void> openEditSheet(BuildContext context, String expenseId) {
    final bloc = context.read<ExpensesBloc>();
    final expense = bloc.state.expenses.firstWhere((e) => e.id == expenseId);
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => BlocProvider.value(
        value: bloc,
        child: AddExpenseSheet(existing: expense),
      ),
    );
  }

  AppBar get appBar => AppBar(title: const Text('Xarajatlar'));

  Widget listView(BuildContext context, ExpensesState state) =>
      ListView.separated(
        padding: const EdgeInsets.all(AppSpacing.lg),
        itemCount: state.expenses.length,
        separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md),
        itemBuilder: (context, index) {
          final expense = state.expenses[index];
          return ExpenseTile(
            expense: expense,
            payerName: state.personById(expense.payerId)?.name ?? '—',
            onTap: () => openEditSheet(context, expense.id),
          );
        },
      );

  Widget get expenses => BlocBuilder<ExpensesBloc, ExpensesState>(
    builder: (context, state) =>
        state.hasNoExpenses ? const EmptyExpenses() : listView(context, state),
  );

  Widget addButton(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(
      AppSpacing.lg,
      AppSpacing.sm,
      AppSpacing.lg,
      AppSpacing.lg,
    ),
    child: ElevatedButton.icon(
      onPressed: () => openAddSheet(context),
      icon: const Icon(Icons.add, size: 20),
      label: const Text("Xarajat qo'shish"),
    ),
  );

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: appBar,
    body: SafeArea(
      top: false,
      child: Column(
        children: [
          Expanded(child: expenses),
          addButton(context),
        ],
      ),
    ),
  );
}
