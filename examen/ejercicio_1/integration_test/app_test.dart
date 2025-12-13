import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:flutter/material.dart';
import 'package:ejercicio_1/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Al ingresar 100°C se muestra 212.0', (
    WidgetTester tester,
  ) async {
    app.main();

    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('input')), '100');

    await tester.tap(find.byKey(const Key('button')));

    await tester.pumpAndSettle();

    expect(find.text('212.0'), findsOneWidget);
  });
}
