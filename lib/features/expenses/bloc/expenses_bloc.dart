import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uuid/uuid.dart';

import 'package:test_project/domain/logic/settlement_calculator.dart';
import 'package:test_project/domain/models/balance.dart';
import 'package:test_project/domain/models/expense.dart';
import 'package:test_project/domain/models/person.dart';
import 'package:test_project/domain/models/settlement.dart';

part 'expenses_bloc.freezed.dart';
part 'expenses_event.dart';
part 'expenses_state.dart';

class ExpensesBloc extends Bloc<ExpensesEvent, ExpensesState> {
  ExpensesBloc({Uuid? uuid}) : uuid = uuid ?? const Uuid(), super(seedState()) {
    on<ExpenseAdded>(onExpenseAdded);
    on<ExpenseUpdated>(onExpenseUpdated);
    on<ExpenseDeleted>(onExpenseDeleted);
    on<PersonAdded>(onPersonAdded);
  }

  final Uuid uuid;

  static ExpensesState seedState() => const ExpensesState(
    people: [
      PersonModel(id: 'p_aziz', name: 'Aziz'),
      PersonModel(id: 'p_bek', name: 'Bek'),
      PersonModel(id: 'p_dilnoza', name: 'Dilnoza'),
    ],
    expenses: [],
  );

  void onExpenseAdded(ExpenseAdded event, Emitter<ExpensesState> emit) {
    final expense = ExpenseModel(
      id: uuid.v4(),
      title: event.title,
      amount: event.amount,
      payerId: event.payerId,
      participantIds: event.participantIds,
    );
    emit(state.copyWith(expenses: [...state.expenses, expense]));
  }

  void onExpenseUpdated(ExpenseUpdated event, Emitter<ExpensesState> emit) {
    final updated = [
      for (final e in state.expenses)
        if (e.id == event.expense.id) event.expense else e,
    ];
    emit(state.copyWith(expenses: updated));
  }

  void onExpenseDeleted(ExpenseDeleted event, Emitter<ExpensesState> emit) {
    final remaining = [
      for (final e in state.expenses)
        if (e.id != event.id) e,
    ];
    emit(state.copyWith(expenses: remaining));
  }

  void onPersonAdded(PersonAdded event, Emitter<ExpensesState> emit) {
    final person = PersonModel(id: uuid.v4(), name: event.name.trim());
    emit(state.copyWith(people: [...state.people, person]));
  }
}
