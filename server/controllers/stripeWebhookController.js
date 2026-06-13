const stripe = require("../lib/stripe");
const UserDetails = require("../models/userDetailsModel");
const { createUserNotification } = require("../services/notificationService");
const {
  getSubscriptionPeriodEndDate,
  getSubscriptionCancelAtDate,
} = require("../helpers/stripeSubscriptionHelper");

const createSubscriptionNotification = async (userId) => {
  await createUserNotification({
    userId,
    type: "purchase",
    title: "Subscription activated",
    body: "Your premium subscription is now active. Enjoy your unlocked astrology features.",
  });
};

const activateSubscription = async (subscription, fallbackUserId) => {
  const userId = subscription.metadata?.userId || fallbackUserId;

  if (!userId) {
    console.log("No userId found in subscription metadata.");
    return;
  }

  const currentUserDetails = await UserDetails.findOne({ user_id: userId });
  const wasAlreadyActive =
    currentUserDetails?.subscription_tier === "premium" &&
    currentUserDetails?.subscription_status === "active";

  const updatedUserDetails = await UserDetails.findOneAndUpdate(
    { user_id: userId },
    {
      subscription_tier: "premium",
      subscription_status: subscription.status,
      payment_provider: "stripe",
      stripe_subscription_id: subscription.id,
      subscription_current_period_end:
        getSubscriptionPeriodEndDate(subscription),
      subscription_cancel_at_period_end:
        subscription.cancel_at_period_end || false,
      subscription_cancel_at: getSubscriptionCancelAtDate(subscription),
    },
    {
      returnDocument: "after",
    },
  );

  if (updatedUserDetails && !wasAlreadyActive) {
    await createSubscriptionNotification(userId);
  }
};

const cancelSubscription = async (subscription) => {
  const userId = subscription.metadata?.userId;

  if (!userId) return;

  await UserDetails.findOneAndUpdate(
    { user_id: userId },
    {
      subscription_tier: "free",
      subscription_status: "canceled",
      stripe_subscription_id: subscription.id,
      subscription_current_period_end:
        getSubscriptionPeriodEndDate(subscription),
      subscription_cancel_at_period_end: false,
      subscription_cancel_at: getSubscriptionCancelAtDate(subscription),
    },
    {
      returnDocument: "after",
    },
  );
};

const handleStripeWebhook = async (req, res) => {
  const signature = req.headers["stripe-signature"];

  let event;

  try {
    event = stripe.webhooks.constructEvent(
      req.body,
      signature,
      process.env.STRIPE_WEBHOOK_SECRET,
    );
  } catch (error) {
    console.error("Stripe webhook signature error:", error.message);
    return res.status(400).send(`Webhook Error: ${error.message}`);
  }

  try {
    switch (event.type) {
      case "checkout.session.completed": {
        const session = event.data.object;

        if (session.mode !== "subscription") break;

        const subscription = await stripe.subscriptions.retrieve(
          session.subscription,
          {
            expand: ["items.data"],
          },
        );

        await activateSubscription(subscription, session.metadata?.userId);
        break;
      }

      case "customer.subscription.created":
      case "customer.subscription.updated": {
        const subscription = event.data.object;

        if (subscription.status === "active") {
          await activateSubscription(subscription);
        }

        if (
          subscription.status === "past_due" ||
          subscription.status === "unpaid" ||
          subscription.status === "canceled"
        ) {
          await UserDetails.findOneAndUpdate(
            { stripe_subscription_id: subscription.id },
            {
              subscription_status: subscription.status,
              subscription_current_period_end:
                getSubscriptionPeriodEndDate(subscription),
              subscription_cancel_at_period_end:
                subscription.cancel_at_period_end || false,
              subscription_cancel_at: getSubscriptionCancelAtDate(subscription),
            },
            {
              returnDocument: "after",
            },
          );
        }

        break;
      }

      case "customer.subscription.deleted": {
        const subscription = event.data.object;
        await cancelSubscription(subscription);
        break;
      }

      case "invoice.payment_failed": {
        const invoice = event.data.object;

        if (!invoice.subscription) break;

        await UserDetails.findOneAndUpdate(
          { stripe_subscription_id: invoice.subscription },
          {
            subscription_status: "past_due",
          },
          {
            returnDocument: "after",
          },
        );

        break;
      }

      default:
        break;
    }

    return res.status(200).json({
      received: true,
    });
  } catch (error) {
    console.error("Stripe webhook handler error:", error);

    return res.status(500).json({
      serverError: error.message,
    });
  }
};

module.exports = {
  handleStripeWebhook,
};
