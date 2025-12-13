import 'package:flutter/material.dart';
import '../../services/mercado_pago_service.dart';

class PaymentScreen extends StatelessWidget {
  final double total;

  const PaymentScreen({Key? key, required this.total}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pago'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                const Icon(Icons.payment, size: 80, color: Colors.green),
                const SizedBox(height: 20),
                const Text(
                  'Total a pagar',
                  style: TextStyle(fontSize: 20),
                ),
                const SizedBox(height: 10),
                Text(
                  'S/. ${total.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.shopping_cart),
                label: const Text(
                  'PAGAR',
                  style: TextStyle(fontSize: 18),
                ),
                onPressed: () async {
                  // ✅ AQUÍ SE PASA EL MONTO (FIX DEL ERROR)
                  await MercadoPagoService.crearPagoMercadoPago(total);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
