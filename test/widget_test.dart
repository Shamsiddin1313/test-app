import 'package:flutter_test/flutter_test.dart';
import 'package:test_project/app.dart';

void main() {
  testWidgets('Bo\'sh holat: xarajat yo\'q xabari ko\'rinadi', (tester) async {
    await tester.pumpWidget(const HisobApp());

    expect(find.text('Xarajatlar'), findsWidgets);
    expect(find.text('Hali xarajat yo\'q'), findsOneWidget);
    expect(find.text("Xarajat qo'shish"), findsOneWidget);
  });

  testWidgets('Yakuniy hisob tabiga o\'tish mumkin', (tester) async {
    await tester.pumpWidget(const HisobApp());

    await tester.tap(find.text('Yakuniy hisob').first);
    await tester.pumpAndSettle();

    expect(find.textContaining('hisob-kitob shu yerda'), findsOneWidget);
  });
}
