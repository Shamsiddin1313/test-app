import 'package:flutter_test/flutter_test.dart';
import 'package:test_project/domain/logic/settlement_calculator.dart';
import 'package:test_project/domain/models/expense.dart';
import 'package:test_project/domain/models/person.dart';

void main() {
  const aziz = PersonModel(id: 'aziz', name: 'Aziz');
  const bek = PersonModel(id: 'bek', name: 'Bek');
  const dilnoza = PersonModel(id: 'dilnoza', name: 'Dilnoza');
  const people = [aziz, bek, dilnoza];

  int sumShares(Map<String, int> shares) =>
      shares.values.fold(0, (a, b) => a + b);

  group('splitShares — pul aniqligi (yaxlitlash)', () {
    test('teng bo\'linadigan summa teng bo\'linadi', () {
      final shares = SettlementCalculator.splitShares(90000, ['a', 'b', 'c']);
      expect(shares, {'a': 30000, 'b': 30000, 'c': 30000});
      expect(sumShares(shares), 90000);
    });

    test('teng bo\'linmagan summada 1 so\'m ham yo\'qolmaydi', () {
      final shares = SettlementCalculator.splitShares(100000, ['a', 'b', 'c']);

      expect(shares, {'a': 33334, 'b': 33333, 'c': 33333});
      expect(sumShares(shares), 100000);
    });

    test('qoldiq birinchi `remainder` ta qatnashchiga taqsimlanadi', () {
      final shares = SettlementCalculator.splitShares(100, [
        'a',
        'b',
        'c',
        'd',
        'e',
        'f',
        'g',
      ]);

      expect(shares, {
        'a': 15,
        'b': 15,
        'c': 14,
        'd': 14,
        'e': 14,
        'f': 14,
        'g': 14,
      });
      expect(sumShares(shares), 100);
    });

    test('bir kishilik xarajat butun summani oladi', () {
      final shares = SettlementCalculator.splitShares(777, ['a']);
      expect(shares, {'a': 777});
    });

    test('qatnashchi bo\'lmasa xato', () {
      expect(
        () => SettlementCalculator.splitShares(100, const []),
        throwsArgumentError,
      );
    });
  });

  group('computeBalances — sof balans', () {
    test('referens misol: 90 000 kechki ovqat + 30 000 taksi', () {
      const expenses = [
        ExpenseModel(
          id: 'e1',
          title: 'Kechki ovqat',
          amount: 90000,
          payerId: 'aziz',
          participantIds: ['aziz', 'bek', 'dilnoza'],
        ),
        ExpenseModel(
          id: 'e2',
          title: 'Taksi',
          amount: 30000,
          payerId: 'bek',
          participantIds: ['aziz', 'bek', 'dilnoza'],
        ),
      ];

      final balances = SettlementCalculator.computeBalances(people, expenses);
      final byId = {for (final b in balances) b.person.id: b.amount};

      expect(byId['aziz'], 50000);
      expect(byId['bek'], -10000);
      expect(byId['dilnoza'], -40000);
    });

    test('barcha balanslar yig\'indisi doim 0', () {
      const expenses = [
        ExpenseModel(
          id: 'e1',
          title: 'Nonushta',
          amount: 100000,
          payerId: 'aziz',
          participantIds: ['aziz', 'bek', 'dilnoza'],
        ),
        ExpenseModel(
          id: 'e2',
          title: 'Kino',
          amount: 55000,
          payerId: 'dilnoza',
          participantIds: ['bek', 'dilnoza'],
        ),
      ];

      final balances = SettlementCalculator.computeBalances(people, expenses);
      final total = balances.fold(0, (a, b) => a + b.amount);
      expect(total, 0);
    });

    test('qism qatnashchilar: payer ulushda qatnashmasligi mumkin', () {
      const expenses = [
        ExpenseModel(
          id: 'e1',
          title: 'Sovg\'a',
          amount: 60000,
          payerId: 'aziz',
          participantIds: ['bek', 'dilnoza'],
        ),
      ];

      final balances = SettlementCalculator.computeBalances(people, expenses);
      final byId = {for (final b in balances) b.person.id: b.amount};

      expect(byId['aziz'], 60000);
      expect(byId['bek'], -30000);
      expect(byId['dilnoza'], -30000);
    });
  });

  group('computeSettlements — eng kam to\'lov', () {
    test('referens misol: 2 ta to\'lov bilan yopiladi', () {
      const expenses = [
        ExpenseModel(
          id: 'e1',
          title: 'Kechki ovqat',
          amount: 90000,
          payerId: 'aziz',
          participantIds: ['aziz', 'bek', 'dilnoza'],
        ),
        ExpenseModel(
          id: 'e2',
          title: 'Taksi',
          amount: 30000,
          payerId: 'bek',
          participantIds: ['aziz', 'bek', 'dilnoza'],
        ),
      ];

      final balances = SettlementCalculator.computeBalances(people, expenses);
      final settlements = SettlementCalculator.computeSettlements(balances);

      expect(settlements.length, 2);

      final pairs = {
        for (final s in settlements) '${s.from.id}->${s.to.id}': s.amount,
      };
      expect(pairs['dilnoza->aziz'], 40000);
      expect(pairs['bek->aziz'], 10000);
    });

    test('to\'lovlar yig\'indisi kreditorlar balansiga teng', () {
      const expenses = [
        ExpenseModel(
          id: 'e1',
          title: 'Mehmonxona',
          amount: 100000,
          payerId: 'aziz',
          participantIds: ['aziz', 'bek', 'dilnoza'],
        ),
      ];

      final balances = SettlementCalculator.computeBalances(people, expenses);
      final settlements = SettlementCalculator.computeSettlements(balances);

      final paid = settlements.fold(0, (a, s) => a + s.amount);
      final credit = balances
          .where((b) => b.amount > 0)
          .fold(0, (a, b) => a + b.amount);
      expect(paid, credit);

      expect(settlements.length, lessThanOrEqualTo(people.length - 1));
    });

    test('balanslar teng bo\'lsa to\'lov shart emas', () {
      const expenses = [
        ExpenseModel(
          id: 'e1',
          title: 'Suv',
          amount: 30000,
          payerId: 'aziz',
          participantIds: ['aziz', 'bek', 'dilnoza'],
        ),
        ExpenseModel(
          id: 'e2',
          title: 'Non',
          amount: 30000,
          payerId: 'bek',
          participantIds: ['aziz', 'bek', 'dilnoza'],
        ),
        ExpenseModel(
          id: 'e3',
          title: 'Choy',
          amount: 30000,
          payerId: 'dilnoza',
          participantIds: ['aziz', 'bek', 'dilnoza'],
        ),
      ];

      final balances = SettlementCalculator.computeBalances(people, expenses);
      final settlements = SettlementCalculator.computeSettlements(balances);
      expect(settlements, isEmpty);
    });

    test('nol balansli kishi to\'lovlarga qo\'shilmaydi', () {
      const expenses = [
        ExpenseModel(
          id: 'e1',
          title: 'Ovqat',
          amount: 60000,
          payerId: 'bek',
          participantIds: ['aziz', 'bek', 'dilnoza'],
        ),
      ];

      final balances = SettlementCalculator.computeBalances(people, expenses);
      final byId = {for (final b in balances) b.person.id: b.amount};
      expect(byId['bek'], 40000);

      const balanced = [
        ExpenseModel(
          id: 'a',
          title: 'x',
          amount: 20000,
          payerId: 'bek',
          participantIds: ['bek'],
        ),
      ];
      final b2 = SettlementCalculator.computeBalances(people, balanced);
      final bekBalance = b2.firstWhere((b) => b.person.id == 'bek');
      expect(bekBalance.amount, 0);
      expect(bekBalance.isSettled, isTrue);

      final settlements = SettlementCalculator.computeSettlements(b2);

      expect(settlements, isEmpty);
    });
  });
}
