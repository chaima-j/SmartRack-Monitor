const mongoose = require('mongoose');

const readingSchema = new mongoose.Schema({
  device: { type: mongoose.Schema.Types.ObjectId, ref: 'Device', required: true },
  sensorType: String,
  value: mongoose.Schema.Types.Mixed,
  unit: String,
  timestamp: { type: Date, default: Date.now }
});

module.exports = mongoose.model('Reading', readingSchema);
