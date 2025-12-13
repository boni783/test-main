import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

class MercadoPagoService {
  static Future<void> crearPagoMercadoPago(double monto) async {
    try {
      final url = Uri.parse(
        'https://us-central1-wimpillay-rtu.cloudfunctions.net/crearPago',
      );

      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'titulo': 'Pago de ticket',
          'precio': monto,
        }),
      );

      // ✅ VER el contenido antes de convertirlo
      print("STATUS CODE: ${response.statusCode}");
      print("RESPUESTA RAW: ${response.body}");

      // ✅ VERIFICAR QUE SEA JSON
      if (response.body.isEmpty || !response.body.trim().startsWith('{')) {
        throw Exception("El servidor no devolvió JSON válido");
      }

      final data = jsonDecode(response.body);

      if (!data.containsKey('init_point')) {
        throw Exception("No se recibió el link de pago");
      }

      final pagoUrl = data['init_point'];

      final uri = Uri.parse(pagoUrl);

      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        throw Exception("No se pudo abrir Mercado Pago");
      }
    } catch (e) {
      print("ERROR MERCADO PAGO: $e");
      rethrow;
    }
  }
}
