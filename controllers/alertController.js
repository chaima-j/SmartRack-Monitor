const Alert = require('../models/Alert');

exports.listAlerts = async (req,res) => {
  const alerts = await Alert.find().populate('device').sort({ createdAt: -1 });
  res.json(alerts);
};

exports.ackAlert = async (req,res) => {
  const alert = await Alert.findById(req.params.id);
  if(!alert) return res.status(404).json({ message: 'Alerte non trouvée' });
  alert.status = 'acknowledged';
  await alert.save();
  res.json(alert);
};
