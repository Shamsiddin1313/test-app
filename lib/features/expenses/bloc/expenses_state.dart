part of 'expenses_bloc.dart';

@freezed
abstract class ExpensesState with _$ExpensesState {
  const ExpensesState._();

  const factory ExpensesState({
    @Default(<PersonModel>[]) List<PersonModel> people,
    @Default(<ExpenseModel>[]) List<ExpenseModel> expenses,
  }) = _ExpensesState;

  bool get hasNoExpenses => expenses.isEmpty;

  List<BalanceModel> get balances =>
      SettlementCalculator.computeBalances(people, expenses);

  List<SettlementModel> get settlements =>
      SettlementCalculator.computeSettlements(balances);

  PersonModel? personById(String id) {
    for (final p in people) {
      if (p.id == id) return p;
    }
    return null;
  }
}
