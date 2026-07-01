part of 'expenses_bloc.dart';

@freezed
sealed class ExpensesEvent with _$ExpensesEvent {
  const factory ExpensesEvent.expenseAdded({
    required String title,
    required int amount,
    required String payerId,
    required List<String> participantIds,
  }) = ExpenseAdded;

  const factory ExpensesEvent.expenseUpdated(ExpenseModel expense) =
      ExpenseUpdated;

  const factory ExpensesEvent.expenseDeleted(String id) = ExpenseDeleted;

  const factory ExpensesEvent.personAdded(String name) = PersonAdded;
}
