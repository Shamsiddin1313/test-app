import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:test_project/domain/logic/settlement_calculator.dart';
import 'package:test_project/domain/models/expense.dart';
import 'package:test_project/domain/models/person.dart';

void main() {
  group('Yakuniy hisob — invariantlar (tasodifiy 2000 senariy)', () {
    final rnd = Random(1313);

    List<PersonModel> makePeople(int n) => [
      for (var i = 0; i < n; i++) PersonModel(id: 'p$i', name: 'P$i'),
    ];

    ExpenseModel makeExpense(int idx, List<PersonModel> people) {
      final amount = 1 + rnd.nextInt(500000);
      final payer = people[rnd.nextInt(people.length)];

      final shuffled = [...people]..shuffle(rnd);
      final take = 1 + rnd.nextInt(people.length);
      final participants = shuffled.take(take).map((p) => p.id).toList();

      return ExpenseModel(
        id: 'e$idx',
        title: 'x$idx',
        amount: amount,
        payerId: payer.id,
        participantIds: participants,
      );
    }

    test('har senariyda hamma tekshiruvlar o\'tadi', () {
      for (var s = 0; s < 2000; s++) {
        final people = makePeople(2 + rnd.nextInt(5)); // 2..6 kishi
        final expenses = [
          for (var i = 0; i < 1 + rnd.nextInt(8); i++) makeExpense(i, people),
        ];

        final balances = SettlementCalculator.computeBalances(people, expenses);
        final settlements = SettlementCalculator.computeSettlements(balances);

        // 1) Balanslar yig'indisi aniq 0.
        final balanceSum = balances.fold(0, (a, b) => a + b.amount);
        expect(balanceSum, 0, reason: 'senariy $s: balanslar yig\'indisi != 0');

        // 2) Har to'lov musbat va from != to.
        for (final t in settlements) {
          expect(t.amount, greaterThan(0), reason: 'senariy $s: nol/manfiy to\'lov');
          expect(t.from.id == t.to.id, isFalse, reason: 'senariy $s: from == to');
        }

        // 3) To'lovlar balanslarni AYNAN yopadi.
        //    Har kishi uchun (olgani - bergani) == balansi.
        final net = {for (final p in people) p.id: 0};
        for (final t in settlements) {
          net[t.to.id] = net[t.to.id]! + t.amount;
          net[t.from.id] = net[t.from.id]! - t.amount;
        }
        for (final b in balances) {
          expect(
            net[b.person.id],
            b.amount,
            reason: 'senariy $s: ${b.person.id} balansi to\'lovlar bilan mos emas',
          );
        }

        // 4) Har to'lov: from = qarzdor, to = kreditor.
        final byId = {for (final b in balances) b.person.id: b.amount};
        for (final t in settlements) {
          expect(byId[t.from.id]! < 0, isTrue, reason: 'senariy $s: from qarzdor emas');
          expect(byId[t.to.id]! > 0, isTrue, reason: 'senariy $s: to kreditor emas');
        }

        // 5) To'lovlar soni n-1 dan oshmaydi (naive yechimdan kam).
        final nonZero = balances.where((b) => b.amount != 0).length;
        expect(
          settlements.length,
          lessThanOrEqualTo(nonZero == 0 ? 0 : nonZero - 1),
          reason: 'senariy $s: to\'lovlar soni juda ko\'p',
        );
      }
    });

    test('splitShares yig\'indisi doim summaga teng', () {
      for (var s = 0; s < 5000; s++) {
        final amount = rnd.nextInt(1000000);
        final n = 1 + rnd.nextInt(9);
        final ids = [for (var i = 0; i < n; i++) 'id$i'];
        final shares = SettlementCalculator.splitShares(amount, ids);
        final sum = shares.values.fold(0, (a, b) => a + b);
        expect(sum, amount, reason: 'summa=$amount, n=$n da yig\'indi buzildi');
        // Ulushlar farqi ko'pi bilan 1 so'm (adolatli taqsimot).
        final mn = shares.values.reduce(min);
        final mx = shares.values.reduce(max);
        expect(mx - mn, lessThanOrEqualTo(1));
      }
    });
  });
}
