const Intervention = require('../models/Intervention');

exports.createIntervention = async (req,res) => {
  const { alertId, deviceId, technicianId, partsReplaced, notes, rating } = req.body;
  const inter = await Intervention.create({
    alert: alertId, device: deviceId, technician: technicianId, partsReplaced, notes, rating
  });
  res.status(201).json(inter);
};

exports.listInterventions = async (req,res) => {
  const list = await Intervention.find().populate('technician').populate('device').sort({ createdAt: -1 });
  res.json(list);
};
