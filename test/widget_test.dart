import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:proposal_ui_app/app/app.dart';

void main() {
  testWidgets('login screen renders', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: AgriTradeApp()));
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Login as Customer'), findsOneWidget);
  });
}
