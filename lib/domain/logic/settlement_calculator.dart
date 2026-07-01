import 'package:test_project/domain/models/balance.dart';
import 'package:test_project/domain/models/expense.dart';
import 'package:test_project/domain/models/person.dart';
import 'package:test_project/domain/models/settlement.dart';

abstract final class SettlementCalculator {
  static Map<String, int> splitShares(int amount, List<String> participantIds) {
    final count = participantIds.length;
    if (count == 0) {
      throw ArgumentError('Xarajatda kamida bitta qatnashchi bo\'lishi kerak.');
    }

    final base = amount ~/ count;
    final remainder = amount % count;

    final shares = <String, int>{};
    for (var i = 0; i < count; i++) {
      shares[participantIds[i]] = base + (i < remainder ? 1 : 0);
    }
    return shares;
  }

  static List<BalanceModel> computeBalances(
    List<PersonModel> people,
    List<ExpenseModel> expenses,
  ) {
    final net = {for (final p in people) p.id: 0};

    for (final expense in expenses) {
      net[expense.payerId] = (net[expense.payerId] ?? 0) + expense.amount;

      final shares = splitShares(expense.amount, expense.participantIds);
      for (final entry in shares.entries) {
        net[entry.key] = (net[entry.key] ?? 0) - entry.value;
      }
    }

    return [
      for (final person in people)
        BalanceModel(person: person, amount: net[person.id] ?? 0),
    ];
  }

  static List<SettlementModel> computeSettlements(List<BalanceModel> balances) {
    final creditors = [
      for (final b in balances)
        if (b.amount > 0) Party(b.person, b.amount),
    ];
    final debtors = [
      for (final b in balances)
        if (b.amount < 0) Party(b.person, -b.amount),
    ];

    final settlements = <SettlementModel>[];

    while (creditors.isNotEmpty && debtors.isNotEmpty) {
      final creditor = maxBy(creditors);
      final debtor = maxBy(debtors);

      final pay = creditor.amount < debtor.amount
          ? creditor.amount
          : debtor.amount;

      settlements.add(
        SettlementModel(from: debtor.person, to: creditor.person, amount: pay),
      );

      creditor.amount -= pay;
      debtor.amount -= pay;

      if (creditor.amount == 0) creditors.remove(creditor);
      if (debtor.amount == 0) debtors.remove(debtor);
    }

    return settlements;
  }

  static List<SettlementModel> computeSettlementsFromExpenses(
    List<PersonModel> people,
    List<ExpenseModel> expenses,
  ) => computeSettlements(computeBalances(people, expenses));

  static Party maxBy(List<Party> parties) {
    var max = parties.first;
    for (final party in parties) {
      if (party.amount > max.amount) max = party;
    }
    return max;
  }
}

class Party {
  Party(this.person, this.amount);

  final PersonModel person;
  int amount;
}
