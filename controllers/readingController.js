const Reading = require('../models/Reading');
const Alert = require('../models/Alert');

exports.createReading = async (req,res) => {
  try {
    const readings = req.body.readings;
    if(!readings || !Array.isArray(readings)) return res.status(400).json({ message: 'readings array required' });

    const saved = [];
    for(const r of readings){
      const doc = await Reading.create({
        device: req.device._id,
        sensorType: r.sensorType,
        value: r.value,
        unit: r.unit || '',
        timestamp: r.timestamp || Date.now()
      });
      saved.push(doc);

      // seuils simples (modifiable)
      if(r.sensorType === 'temperature' && r.value > 35){
        await Alert.create({ device: req.device._id, sensorType: 'temperature', level: 'critical', message: `Temp élevée: ${r.value}°C`});
      }
      if(r.sensorType === 'vibration' && r.value > 1.0){
        await Alert.create({ device: req.device._id, sensorType: 'vibration', level: 'warning', message: `Vibration: ${r.value}`});
      }
      if(r.sensorType === 'voltage' && r.value < 200){
        await Alert.create({ device: req.device._id, sensorType: 'voltage', level: 'warning', message: `Tension basse: ${r.value}V`});
      }
    }
    res.status(201).json({ savedCount: saved.length });
  } catch (err) { res.status(500).json({ message: err.message }); }
};
