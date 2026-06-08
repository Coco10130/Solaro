require("dotenv").config();
const express = require("express");
const cors = require("cors");
// const bodyParser = require("body-parser");
const cookieParser = require("cookie-parser");
const session = require("express-session");
const passport = require("passport");
const mongoose = require("mongoose");
const { multerErrorHandler } = require("./middlewares/multerMiddleware");
const { apiRateLimiter } = require("./middlewares/rateLimiterMiddleware");
require("./lib/googlePassportConfig");
require("./lib/applePassportConfig");

const authRoute = require("./routes/authRoute");
const compatibilityRoute = require("./routes/compatibilityRoute");
const profileRoute = require("./routes/profileRoute");
const horoscopeRoute = require("./routes/horoscopeRoute");
const locationRoute = require("./routes/locationRoute");
const notificationRoute = require("./routes/notificationRoute");
const friendRoute = require("./routes/friendRoute");
const astrologyRoute = require("./routes/astrologyReadingRoute");
const cosmicInsightRoute = require("./routes/dailyCosmicInsightRoute");
const planetaryHourRoute = require("./routes/planetaryHourRoute");
const voidRoute = require("./routes/voidRoute");
const houseRoute = require("./routes/houseRoute");
const chartRoute = require("./routes/chartRoute.js");
const subscriptionRoutes = require("./routes/subscriptionRoute.js");
const stripeWebhookRoutes = require("./routes/stripeWebhookRoute.js");
const { startNotificationJob } = require("./jobs/notificationJob.js");

const { app, server } = require("./lib/socket");

const corsOptions = {
  origin: true,
  credentials: true,
};

app.use(
  session({
    secret: "secretAuth20",
    resave: false,
    saveUninitialized: false,
  }),
);

app.use(cookieParser());
// app.use(bodyParser.json());
app.use(passport.initialize());
app.use(passport.session());
app.use(cors(corsOptions));
app.use(apiRateLimiter);

app.use("/api/stripe", stripeWebhookRoutes);

app.use(express.json());

app.use("/api/auth", authRoute);
app.use("/api/compatibility", compatibilityRoute);
app.use("/api/profile", profileRoute);
app.use("/api/horoscope", horoscopeRoute);
app.use("/api/location", locationRoute);
app.use("/api/notification", notificationRoute);
app.use("/api/friend", friendRoute);
app.use("/api/astrology", astrologyRoute);
app.use("/api/cosmic-insight", cosmicInsightRoute);
app.use("/api", planetaryHourRoute);
app.use("/api/void", voidRoute);
app.use("/api/house", houseRoute);
app.use("/api/chart", chartRoute);

app.use("/api/subscriptions", subscriptionRoutes);

app.get("/", (req, res) => {
  res.send("Solaro server is running");
});

app.use(multerErrorHandler);

const port = process.env.PORT || 8080;

mongoose
  .connect(process.env.MONGODB_URI)
  .then(async () => {
    console.log("Connected to MongoDB");
    startNotificationJob();

    server.listen(port, () => {
      console.log(`Server is running on port ${port}`);
    });
  })
  .catch((error) => {
    console.error(`Error:  ${error.message}`);
  });
