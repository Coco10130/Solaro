const { Server } = require("socket.io");
const http = require("http");
const express = require("express");

const app = express();
app.set("trust proxy", 1);

const server = http.createServer(app);

const io = new Server(server, {
  cors: {
    origin: "*",
    credentials: true,
    transports: ["websocket", "polling"],
    pingTimeout: 60000,
  },
});

io.use((socket, next) => {
  const apiKey = socket.handshake.auth?.apiKey;
  if (apiKey !== process.env.SOCKET_API_KEY) {
    const error = new Error("Socket authentication failed: Invalid API Key");
    error.data = { content: "Please provide a valid API Key." };
    return next(error);
  }

  return next();
});

io.on("connection", (socket) => {
  console.log(`Socket disconnected: ${socket.id}`);

  try {
    const rooms = Array.from(io.sockets.adapter.rooms.keys());
    socket.emit("roomsList", rooms);
  } catch (error) {}
});

function emitToUsers(userId, event, payload) {
  io.to(String(userId)).emit(event, payload);
}

module.exports = { io, app, server, emitToUsers };
