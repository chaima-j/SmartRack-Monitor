const mongoose = require('mongoose');

const alertSchema = new mongoose.Schema({
  device: { type: mongoose.Schema.Types.ObjectId, ref: 'Device' },
  sensorType: String,
  level: { type: String, enum: ['info','warning','critical'], default: 'info' },
  message: String,
  createdAt: { type: Date, default: Date.now },
  status: { type: String, enum: ['new','acknowledged','resolved'], default: 'new' },
  assignedTo: { type: mongoose.Schema.Types.ObjectId, ref: 'User' }
});

module.exports = mongoose.model('Alert', alertSchema);
