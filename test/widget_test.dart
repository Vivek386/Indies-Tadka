import 'package:flutter_test/flutter_test.dart';
import 'package:indies_tadka/app.dart';

void main() {
  testWidgets('splash → onboarding skip → login → feed tabs', (tester) async {
    await tester.pumpWidget(const IndiesTadkaApp());
    expect(find.text('Indies Tadka'), findsWidgets);

    await tester.pump(const Duration(milliseconds: 2500));
    await tester.pumpAndSettle();

    expect(find.text('Skip'), findsOneWidget);
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
    await tester.tap(find.text('Log in'));
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsOneWidget);
    expect(find.textContaining('cooking'), findsOneWidget);

    await tester.tap(find.text('Discover'));
    await tester.pumpAndSettle();
    expect(find.text('All'), findsOneWidget);

    await tester.tap(find.text('Map'));
    await tester.pumpAndSettle();
    expect(find.text('Taste Map'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Your kitchen'), findsOneWidget);
  });
}
