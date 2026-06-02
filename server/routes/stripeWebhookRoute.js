const express = require("express");
const {
  handleStripeWebhook,
} = require("../controllers/stripeWebhookController");

const router = express.Router();

router.post(
  "/v1/webhook",
  express.raw({ type: "application/json" }),
  handleStripeWebhook,
);

router.get("/success", (req, res) => {
  return res.send(`
    <html>
      <body style="font-family: Arial; text-align: center; padding: 40px;">
        <h2>Payment successful</h2>
        <p>Your payment was successful. You can now return to the app.</p>
      </body>
    </html>
  `);
});

router.get("/cancel", (req, res) => {
  return res.send(`
    <html>
      <body style="font-family: Arial; text-align: center; padding: 40px;">
        <h2>Payment cancelled</h2>
        <p>Your payment was cancelled. You can now return to the app.</p>
      </body>
    </html>
  `);
});

router.get("/portal-return", (req, res) => {
  return res.send(`
    <html>
      <body style="font-family: Arial; text-align: center; padding: 40px;">
        <h2>Subscription settings closed</h2>
        <p>You can now return to the app.</p>
      </body>
    </html>
  `);
});

module.exports = router;
