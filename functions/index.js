const functions = require("firebase-functions");
const { MercadoPagoConfig, Preference } = require("mercadopago");

// ✅ TOKEN DESDE SECRET
const client = new MercadoPagoConfig({
  accessToken: process.env.MP_TOKEN,
});

// ✅ FUNCIÓN DE PRUEBA
exports.test = functions.https.onRequest((req, res) => {
  res.send("Firebase Functions funcionando correctamente ✅");
});

exports.crearPago = functions.https.onRequest(async (req, res) => {
  try {
    const { titulo, precio } = req.body;

    const preference = new Preference(client);

    const result = await preference.create({
      body: {
        items: [
          {
            title: titulo,
            quantity: 1,
            currency_id: "PEN",
            unit_price: Number(precio),
          },
        ],
      },
    });

    // ✅ SIEMPRE RESPONDER JSON
    return res.status(200).json({
      id: result.id,
      init_point: result.init_point,
    });

  } catch (error) {
    console.error("ERROR MERCADO PAGO:", error);

    // ✅ TAMBIÉN JSON EN EL ERROR
    return res.status(500).json({
      error: "Error creando el pago",
    });
  }
});
