// seeders/UserSeed

const mongoose = require("mongoose");
const User = require("../models/userModel");
const bcrypt = require("bcryptjs");
require("dotenv").config();

async function seedUser() {
  await mongoose.connect(process.env.MONGODB_URI);
  console.log("✅ MongoDB connected");

  const clientEmail = "client@gmail.com";
  const clientPassword = "12345678";

  let clientUser = await User.findOne({ email: clientEmail });

  if (!clientUser) {
    const hashedPassword = await bcrypt.hash(clientPassword, 10);
    clientUser = new User({
      user_name: "Client",
      email: clientEmail,
      role: "user",
      full_name: "Client User",
      user_image:
        "https://res.cloudinary.com/dyh0e7q7q/image/upload/v1766934455/profiles/zxr7lytlwtu2gmk0ovkt.png",
      password: hashedPassword,
      user_avatar: "https://placehold.co/300x300/orange/white",
    });

    await clientUser.save();
    console.log("Client user created:", clientEmail);

    process.exit(0);
  } else {
    console.log("Client user already exists:", clientEmail);
  }
}

seedUser();
