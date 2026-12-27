import 'package:app3_expense_tracker/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('home shows an empty state', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const ExpenseApp());
    await tester.pumpAndSettle();
    expect(find.text('Balance'), findsOneWidget);
    expect(find.textContaining('No transactions yet'), findsOneWidget);
  });
}