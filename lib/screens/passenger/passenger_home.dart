import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:wimpillay_main/models/ticket_model.dart';
import 'package:wimpillay_main/services/ticket_service.dart';
import 'package:wimpillay_main/screens/passenger/ticket_screen.dart';
import 'package:wimpillay_main/screens/auth/auth_service.dart';
import 'package:wimpillay_main/services/mercado_pago_service.dart';

class PassengerHome extends StatefulWidget {
  const PassengerHome({super.key});

  @override
  State<PassengerHome> createState() => _PassengerHomeState();
}

class _PassengerHomeState extends State<PassengerHome> {
  int adult = 0;
  int university = 0;
  int school = 0;

  final double adultPrice = 1.0;
  final double universityPrice = 0.5;
  final double schoolPrice = 0.5;

  bool _isProcessing = false;

  double get total =>
      adult * adultPrice + university * universityPrice + school * schoolPrice;

  final TicketService _ticketService = TicketService();
  final user = FirebaseAuth.instance.currentUser;
  final AuthService _authService = AuthService();

  // ✅ FUNCIÓN DE PAGO CORREGIDA
  Future<void> _pagarConMercadoPago() async {
    if (total <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Debe seleccionar al menos un pasajero')),
      );
      return;
    }

    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Error: No se encontró usuario')),
      );
      return;
    }

    setState(() => _isProcessing = true);

    try {
      // ✅ 1️⃣ ENVIAR SOLO EL MONTO (CORRECTO)
      await MercadoPagoService.crearPagoMercadoPago(total);

      // ✅ 2️⃣ CREAR TICKET DESPUÉS DEL PAGO
      final ticket = await _ticketService.createTicket(
        userId: user!.uid,
        adultCount: adult,
        universityCount: university,
        schoolCount: school,
        totalAmount: total,
      );

      if (!mounted) return;

      // ✅ 3️⃣ REDIRIGIR AL TICKET
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => TicketScreen(ticket: ticket),
        ),
      );

      // ✅ LIMPIAR CONTADORES
      setState(() {
        adult = 0;
        university = 0;
        school = 0;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error en el pago: $e')),
      );
    } finally {
      setState(() => _isProcessing = false);
    }
  }

  void _signOut() async {
    await _authService.signOut();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Comprar Ticket'),
        actions: [
          IconButton(
            icon: const Icon(Icons.confirmation_number),
            onPressed: () {
              Navigator.pushNamed(context, '/passenger-tickets');
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _signOut,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildCounter(
              'Adultos',
              adultPrice,
              adult,
              () => setState(() => adult++),
              () => setState(() => adult > 0 ? adult-- : adult),
            ),
            _buildCounter(
              'Universitarios',
              universityPrice,
              university,
              () => setState(() => university++),
              () => setState(() => university > 0 ? university-- : university),
            ),
            _buildCounter(
              'Escolares',
              schoolPrice,
              school,
              () => setState(() => school++),
              () => setState(() => school > 0 ? school-- : school),
            ),
            const SizedBox(height: 20),
            Text(
              'Total: S/. ${total.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const Spacer(),
            _isProcessing
                ? const CircularProgressIndicator()
                : SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _pagarConMercadoPago,
                      child: const Text(
                        'PAGAR',
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                  ),
          ],
        ),
      ),
    );
  }

  Widget _buildCounter(
    String label,
    double price,
    int value,
    VoidCallback onAdd,
    VoidCallback onRemove,
  ) {
    return Card(
      child: ListTile(
        title: Text('$label - S/. $price'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(icon: const Icon(Icons.remove), onPressed: onRemove),
            Text('$value'),
            IconButton(icon: const Icon(Icons.add), onPressed: onAdd),
          ],
        ),
      ),
    );
  }
}
