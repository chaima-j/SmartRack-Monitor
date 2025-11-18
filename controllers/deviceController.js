const Device = require('../models/Device');

exports.createDevice = async (req,res) => {
  try {
    const { name, type, location, apiKey } = req.body;
    const exists = await Device.findOne({ apiKey });
    if(exists) return res.status(400).json({ message: 'API key déjà utilisée' });
    const device = await Device.create({ name, type, location, apiKey });
    res.status(201).json(device);
  } catch (err) { res.status(500).json({ message: err.message }); }
};

exports.getDevices = async (req,res) => {
  const devices = await Device.find();
  res.json(devices);
};
