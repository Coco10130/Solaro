const getSubscriptionPeriodEndDate = (subscription) => {
  const timestamp =
    subscription.current_period_end ||
    subscription.items?.data?.[0]?.current_period_end;

  return timestamp ? new Date(timestamp * 1000) : null;
};

const getSubscriptionCancelAtDate = (subscription) => {
  const timestamp = subscription.cancel_at;

  return timestamp ? new Date(timestamp * 1000) : null;
};

module.exports = {
  getSubscriptionPeriodEndDate,
  getSubscriptionCancelAtDate,
};
