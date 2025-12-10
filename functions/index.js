const functions = require("firebase-functions");
const admin = require("firebase-admin");
const fetch = require("node-fetch");

admin.initializeApp();

exports.createYapePayment = functions.https.onCall(async (data, context) => {
  const { amount, orderId } = data;

  if (!amount || amount <= 0) {
    throw new functions.https.HttpsError(
      "invalid-argument",
      "Monto inválido"
    );
  }

  const response = await fetch(
    "https://api.mercadopago.com/v1/payments",
    {
      method: "POST",
      headers: {
        Authorization: `Bearer ${functions.config().mp.token}`,
        "Content-Type": "application/json",
      },
      body: JSON.stringify({
        transaction_amount: amount,
        description: "Pago Wimpillay (Sandbox)",
        payment_method_id: "yape",
        payer: {
          email: "test_user@test.com",
        },
        metadata: {
          order_id: orderId || "SIN-ORDEN",
        },
      }),
    }
  );

  const result = await response.json();

  return result;
});
