const stripe = require("../lib/stripe");
const User = require("../models/userModel");
const UserDetails = require("../models/userDetailsModel");
const HttpError = require("../utils/httpErrorUtil");
const tokenDecode = require("../helpers/tokenDecoderHelper");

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

    const session = await stripe.checkout.sessions.create({
      mode: "subscription",
      customer: stripeCustomerId,
      line_items: [
        {
          price: process.env.STRIPE_PRICE_ID,
          quantity: 1,
        },
      ],
      success_url: `${process.env.SERVER_URL}api/stripe/success?session_id={CHECKOUT_SESSION_ID}`,
      cancel_url: `${process.env.SERVER_URL}api/stripe/cancel`,
      metadata: {
        userId: userId.toString(),
      },
      subscription_data: {
        metadata: {
          userId: userId.toString(),
        },
      },
    });

    return res.status(200).json({
      success: true,
      data: {
        checkoutUrl: session.url,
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
  createCustomerPortalSession,
};
