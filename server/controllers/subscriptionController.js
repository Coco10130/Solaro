const stripe = require("../lib/stripe");
const User = require("../models/userModel");
const UserDetails = require("../models/userDetailsModel");
const HttpError = require("../utils/httpErrorUtil");
const tokenDecode = require("../helpers/tokenDecoderHelper");
const {
  getInvoiceClientSecret,
  getInvoiceId,
} = require("../helpers/stripeInvoiceHelper");
const {
  getSubscriptionPeriodEndDate,
  getSubscriptionCancelAtDate,
} = require("../helpers/stripeSubscriptionHelper");

const createCheckoutSession = async (req, res) => {
  try {
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;

    const user = await User.findById(userId).lean();
    if (!user) throw new HttpError("User not found", 404);

    const userDetails = await UserDetails.findOne({ user_id: userId });
    if (!userDetails) throw new HttpError("User details not found", 404);

    if (
      userDetails.subscription_tier === "premium" &&
      userDetails.subscription_status === "active"
    ) {
      throw new HttpError("You already have an active subscription.", 400);
    }

    let stripeCustomerId = userDetails.stripe_customer_id;

    if (!stripeCustomerId) {
      const customer = await stripe.customers.create({
        email: user.email,
        name: user.full_name,
        metadata: {
          userId: userId.toString(),
        },
      });

      stripeCustomerId = customer.id;

      userDetails.stripe_customer_id = stripeCustomerId;
      userDetails.payment_provider = "stripe";
      await userDetails.save();
    }

    const subscription = await stripe.subscriptions.create({
      customer: stripeCustomerId,
      items: [
        {
          price: process.env.STRIPE_PRICE_ID,
        },
      ],
      payment_behavior: "default_incomplete",
      payment_settings: {
        save_default_payment_method: "on_subscription",
      },
      metadata: {
        userId: userId.toString(),
      },
      expand: ["latest_invoice"],
    });

    const invoiceId = getInvoiceId(subscription.latest_invoice);
    const invoice = invoiceId
      ? await stripe.invoices.retrieve(invoiceId, {
          expand: [
            "confirmation_secret",
            "payments.data.payment.payment_intent",
          ],
        })
      : subscription.latest_invoice;

    const clientSecret = getInvoiceClientSecret(invoice);

    if (!clientSecret) {
      throw new HttpError(
        "Unable to create payment intent client secret.",
        500,
      );
    }

    return res.status(200).json({
      success: true,
      data: {
        id: invoice.id,
        checkoutUrl: invoice?.hosted_invoice_url || null,
        clientSecret: clientSecret,
      },
    });
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({
        success: false,
        errorMessage: error.message,
      });
    }

    return res.status(500).json({
      success: false,
      serverError: error.message,
    });
  }
};

const cancelSubscription = async (req, res) => {
  try {
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;

    const userDetails = await UserDetails.findOne({ user_id: userId });
    if (!userDetails) throw new HttpError("User details not found", 404);

    if (!userDetails.stripe_subscription_id) {
      throw new HttpError("Active Stripe subscription not found.", 404);
    }

    if (
      userDetails.subscription_tier !== "premium" ||
      userDetails.subscription_status !== "active"
    ) {
      throw new HttpError("No active subscription to cancel.", 400);
    }

    const subscription = await stripe.subscriptions.update(
      userDetails.stripe_subscription_id,
      {
        cancel_at_period_end: true,
        metadata: {
          userId: userId.toString(),
        },
      },
    );

    userDetails.subscription_status = subscription.status;
    userDetails.subscription_current_period_end =
      getSubscriptionPeriodEndDate(subscription);
    userDetails.subscription_cancel_at_period_end =
      subscription.cancel_at_period_end;
    userDetails.subscription_cancel_at =
      getSubscriptionCancelAtDate(subscription);
    await userDetails.save();

    return res.status(200).json({
      success: true,
      message: "Subscription will be canceled at the end of the billing period.",
      data: {
        subscriptionStatus: userDetails.subscription_status,
        cancelAtPeriodEnd: userDetails.subscription_cancel_at_period_end,
        cancelAt: userDetails.subscription_cancel_at,
        currentPeriodEnd: userDetails.subscription_current_period_end,
      },
    });
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({
        success: false,
        errorMessage: error.message,
      });
    }

    return res.status(500).json({
      success: false,
      serverError: error.message,
    });
  }
};

const createCustomerPortalSession = async (req, res) => {
  try {
    const userToken = tokenDecode(req.headers.authorization);
    const userId = userToken.id;

    const userDetails = await UserDetails.findOne({ user_id: userId }).lean();
    if (!userDetails) throw new HttpError("User details not found", 404);

    if (!userDetails.stripe_customer_id) {
      throw new HttpError("Stripe customer not found.", 404);
    }

    const portalSession = await stripe.billingPortal.sessions.create({
      customer: userDetails.stripe_customer_id,
      return_url: `${process.env.CLIENT_URL}/profile`,
    });

    return res.status(200).json({
      success: true,
      data: {
        portalUrl: portalSession.url,
      },
    });
  } catch (error) {
    if (error instanceof HttpError) {
      return res.status(error.statusCode).json({
        success: false,
        errorMessage: error.message,
      });
    }

    return res.status(500).json({
      success: false,
      serverError: error.message,
    });
  }
};

module.exports = {
  createCheckoutSession,
  cancelSubscription,
  createCustomerPortalSession,
};
