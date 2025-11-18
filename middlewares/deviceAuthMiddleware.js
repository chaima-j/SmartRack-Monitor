const Device = require('../models/Device');

exports.deviceAuth = async (req,res,next) => {
  const apiKey = req.headers['x-api-key'];
  if(!apiKey) return res.status(401).json({ message: 'Device API key requise' });
  const device = await Device.findOne({ apiKey });
  if(!device) return res.status(401).json({ message: 'API key invalide' });
  req.device = device;
  device.lastSeen = new Date();
  await device.save();
  next();
};
