const functions = require('firebase-functions');
const mercadopago = require('mercadopago').default;

// Configurar token de Mercado Pago
mercadopago.configurations.setAccessToken(functions.config().mp.token);

exports.crearPago = functions.https.onRequest(async (req, res) => {
  const paymentData = {
    transaction_amount: 100,
    description: 'Test Payment',
    payment_method_id: 'pix',
    payer: {
      email: 'test_user@test.com'
    }
  };

  try {
    const payment = await mercadopago.payment.create(paymentData);
    res.status(200).send(payment);
  } catch (error) {
    console.error(error);
    res.status(500).send(error);
  }
});
