const mongoose = require('mongoose');

const interventionSchema = new mongoose.Schema({
  alert: { type: mongoose.Schema.Types.ObjectId, ref: 'Alert' },
  device: { type: mongoose.Schema.Types.ObjectId, ref: 'Device' },
  technician: { type: mongoose.Schema.Types.ObjectId, ref: 'User' },
  partsReplaced: String,
  notes: String,
  rating: Number,
  createdAt: { type: Date, default: Date.now }
});

module.exports = mongoose.model('Intervention', interventionSchema);
