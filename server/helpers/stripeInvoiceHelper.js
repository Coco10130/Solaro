const getInvoiceClientSecret = (invoice) => {
  if (!invoice || typeof invoice === "string") {
    return null;
  }

  if (invoice.confirmation_secret?.client_secret) {
    return invoice.confirmation_secret.client_secret;
  }

  if (invoice.payment_intent?.client_secret) {
    return invoice.payment_intent.client_secret;
  }

  const invoicePayments = invoice.payments?.data || [];

  for (const invoicePayment of invoicePayments) {
    const paymentIntent = invoicePayment.payment?.payment_intent;

    if (paymentIntent?.client_secret) {
      return paymentIntent.client_secret;
    }
  }

  return null;
};

const getInvoiceId = (invoice) => {
  if (!invoice) {
    return null;
  }

  if (typeof invoice === "string") {
    return invoice;
  }

  return invoice.id || null;
};

module.exports = {
  getInvoiceClientSecret,
  getInvoiceId,
};
