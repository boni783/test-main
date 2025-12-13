// Importa los widgets principales de Flutter
import 'package:flutter/material.dart';

// Importa la función de conversión
import 'converter.dart';

// Función principal que inicia la aplicación
void main() {
  runApp(const MyApp());
}

// Widget principal sin estado
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ConvertScreen(),
    );
  }
}

// Widget con estado porque el resultado cambia dinámicamente
class ConvertScreen extends StatefulWidget {
  const ConvertScreen({super.key});

  @override
  State<ConvertScreen> createState() => _ConvertScreenState();
}

class _ConvertScreenState extends State<ConvertScreen> {
  // Controlador para capturar el texto del TextField
  final TextEditingController controller = TextEditingController();

  // Variable donde se guarda el resultado de la conversión
  String resultado = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Barra superior de la aplicación
      appBar: AppBar(
        title: const Text('Convertidor de Temperatura'),
        centerTitle: true,
      ),

      // Cuerpo de la pantalla con márgenes
      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Título principal
            const Text(
              'Celsius → Fahrenheit',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 25),

            // Campo de entrada de texto
            TextField(
              key: const Key('input'), // Necesario para testWidgets
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Ingrese grados Celsius',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                prefixIcon: const Icon(Icons.thermostat),
              ),
            ),

            const SizedBox(height: 20),

            // Botón de conversión
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                key: const Key('button'), // Necesario para testWidgets
                onPressed: () {
                  final celsius = double.parse(controller.text);

                  // setState actualiza la UI con el nuevo resultado
                  setState(() {
                    resultado = convertirCelsius(celsius).toString();
                  });
                },
                child: const Text('Convertir', style: TextStyle(fontSize: 18)),
              ),
            ),

            const SizedBox(height: 30),

            // Resultado grande y visible
            Text(
              resultado,
              key: const Key('result'),
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
