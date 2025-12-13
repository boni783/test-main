// Importa herramientas para pruebas de widgets
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// Importa la app principal
import 'package:ejercicio_1/main.dart';

void main() {
  // Prueba de widget que simula la interacción del usuario
  testWidgets('Al ingresar 0°C se muestra 32.0 en pantalla', (
    WidgetTester tester,
  ) async {
    // Carga la aplicación en el entorno de prueba
    await tester.pumpWidget(const MyApp());

    // Ingresa el valor "0" en el TextField
    await tester.enterText(find.byKey(const Key('input')), '0');

    // Simula la pulsación del botón Convertir
    await tester.tap(find.byKey(const Key('button')));

    // Refresca la interfaz luego del setState
    await tester.pump();

    // Verifica que el texto "32.0" aparezca en pantalla
    expect(find.text('32.0'), findsOneWidget);
  });
}
