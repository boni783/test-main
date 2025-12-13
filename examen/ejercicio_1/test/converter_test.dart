// Paquete de Flutter para realizar pruebas unitarias
import 'package:flutter_test/flutter_test.dart';

// Importa la lógica que se va a probar
import 'package:ejercicio_1/converter.dart';

void main() {
  // Prueba unitaria que valida la lógica de conversión
  test('Convertir 0°C debe retornar 32°F', () {
    // Se ejecuta la función con el valor de entrada 0
    final resultado = convertirCelsius(0);

    // expect compara el valor obtenido con el esperado
    expect(resultado, 32);
  });
}
