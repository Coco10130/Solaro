const express = require("express");
const cors = require("cors");
const bodyParser = require("body-parser");
const cookieParser = require("cookie-parser");
const session = require("express-session");
const passport = require("passport");
const mongoose = require("mongoose");
require("dotenv").config();
require("./lib/PassportConfig");

const authRoute = require("./routes/AuthRoute");
const profileRoute = require("./routes/ProfileRoute");
const horoscopeRoute = require("./routes/HoroscopeRoute");
const locationRoute = require("./routes/LocationRoute");

const { app, server } = require("./lib/Socket");

const corsOptions = {
  origin: true,
  credentials: true,
};

app.use(
  session({
    secret: "secretAuth20",
    resave: false,
    saveUninitialized: false,
  })
);
app.use(express.json());
app.use(cookieParser());
app.use(bodyParser.json());
app.use(passport.initialize());
app.use(passport.session());
app.use(cors(corsOptions));

app.use("/api/auth", authRoute);
app.use("/api/profile", profileRoute);
app.use("/api/horoscope", horoscopeRoute);
app.use("/api/location", locationRoute);

app.get("/", (req, res) => {
  res.send("Astrology Dating App Server is running");
});

const port = process.env.PORT || 8080;

mongoose
  .connect(process.env.MONGODB_URI)
  .then(() => {
    console.log("Connected to MongoDB");

    server.listen(port, () => {
      console.log(`Server is running on port ${port}`);
    });
  })
  .catch((error) => {
    console.error(`Error:  ${error.message}`);
  });
