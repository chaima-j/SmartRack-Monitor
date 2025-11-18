const express = require('express');
const router = express.Router();
const { createIntervention, listInterventions } = require('../controllers/interventionController');
const { protect, authorize } = require('../middlewares/authMiddleware');

router.post('/', protect, authorize('admin','technician'), createIntervention);
router.get('/', protect, authorize('admin','technician'), listInterventions);

module.exports = router;
