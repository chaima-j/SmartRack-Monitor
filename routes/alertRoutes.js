const express = require('express');
const router = express.Router();
const { listAlerts, ackAlert } = require('../controllers/alertController');
const { protect, authorize } = require('../middlewares/authMiddleware');

router.get('/', protect, authorize('admin','technician'), listAlerts);
router.post('/:id/ack', protect, authorize('admin','technician'), ackAlert);

module.exports = router;
