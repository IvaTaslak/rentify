import 'package:flutter_test/flutter_test.dart';
import 'package:rentify/main.dart';

void main() {
  testWidgets('Splash screen navigates to login', (WidgetTester tester) async {
    await tester.pumpWidget(const RentifyApp());

    expect(find.text('Rentify'), findsOneWidget);
    expect(find.text('Find your next home.'), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.text('Welcome back!'), findsOneWidget);
    expect(find.text('Sign in'), findsOneWidget);
  });
}
