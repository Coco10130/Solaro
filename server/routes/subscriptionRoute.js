const express = require("express");
const {
  createCheckoutSession,
  cancelSubscription,
  createCustomerPortalSession,
} = require("../controllers/subscriptionController");

const router = express.Router();

router.post("/v1/checkout-session", createCheckoutSession);

router.post("/v1/cancel", cancelSubscription);

router.post("/v1/customer-portal", createCustomerPortalSession);

module.exports = router;
