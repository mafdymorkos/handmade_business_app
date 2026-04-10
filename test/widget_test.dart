import 'package:flutter_test/flutter_test.dart';
import 'package:handmade_business_app/app/app.dart';

void main() {
  testWidgets('app shell renders bottom navigation tabs', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const HandmadeBusinessApp());
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Pricing'), findsOneWidget);
    expect(find.text('Templates'), findsOneWidget);
    expect(find.text('Orders'), findsOneWidget);
    expect(find.text('Materials'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
  });

  testWidgets('home screen title renders', (WidgetTester tester) async {
    await tester.pumpWidget(const HandmadeBusinessApp());
    await tester.pumpAndSettle();

    expect(find.text('Handmade Business'), findsOneWidget);
  });
}