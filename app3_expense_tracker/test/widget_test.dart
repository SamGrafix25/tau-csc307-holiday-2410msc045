import 'package:app3_expense_tracker/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('home shows an empty state', (tester) async {
    await tester.pumpWidget(const ExpenseApp());
    expect(find.text('Balance'), findsOneWidget);
    expect(find.textContaining('No transactions yet'), findsOneWidget);
  });
}