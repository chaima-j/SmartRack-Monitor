const express = require('express');
const router = express.Router();
const { createDevice, getDevices } = require('../controllers/deviceController');
const { protect, authorize } = require('../middlewares/authMiddleware');

router.post('/', protect, authorize('admin'), createDevice);
router.get('/', protect, authorize('admin'), getDevices);

module.exports = router;
