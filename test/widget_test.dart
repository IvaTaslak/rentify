import 'package:flutter_test/flutter_test.dart';
import 'package:rentify/main.dart';

void main() {
  testWidgets('Rentify splash screen is displayed', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const RentifyApp());

    expect(find.text('Rentify'), findsOneWidget);
    expect(find.text('Find your next home.'), findsOneWidget);
  });
}
