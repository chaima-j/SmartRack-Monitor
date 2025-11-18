// scripts/seed.js

import mongoose from "mongoose";
import dotenv from "dotenv";

import User from "../models/User.js";
import Rack from "../models/Rack.js";
import Device from "../models/Device.js";

dotenv.config();

// ✅ Connexion MongoDB
async function connectDB() {
  try {
    await mongoose.connect(process.env.MONGO_URI, {
      serverSelectionTimeoutMS: 10000,
    });

    console.log("✅ Connected to MongoDB (Seed Script)");
  } catch (err) {
    console.error("❌ Database connection failed:", err);
    process.exit(1);
  }
}

// ✅ Script d'initialisation des données
async function seed() {
  try {
    console.log("🚀 Starting initial data creation...");

    // 1️⃣ Admin
    const existingAdmin = await User.findOne({ role: "admin" });
    if (!existingAdmin) {
      await User.create({
        username: "admin",
        email: "admin@smartrack.com",
        password: "Admin123", // sera hashé automatiquement
        role: "admin",
      });
      console.log("✅ Admin user created");
    } else {
      console.log("ℹ️ Admin already exists");
    }

    // 2️⃣ Rack par défaut
    const rack = await Rack.findOne();
    if (!rack) {
      const newRack = await Rack.create({
        name: "Rack 01",
        location: "Salle Serveur A",
      });
      console.log("✅ Rack created");

      // 3️⃣ Device lié au rack créé
      const device = await Device.findOne();
      if (!device) {
        await Device.create({
          name: "Machine Test ESP32",
          type: "ESP32",
          rackId: newRack._id,
        });
        console.log("✅ Device created");
      }
    } else {
      console.log("ℹ️ Rack already exists");
    }

    console.log("🎉 Seed completed successfully!");
    process.exit(0);

  } catch (error) {
    console.error("❌ Error during seed:", error);
    process.exit(1);
  }
}

// ✅ Lancer le script
connectDB().then(seed);
