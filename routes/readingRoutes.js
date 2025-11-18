const express = require('express');
const router = express.Router();
const { deviceAuth } = require('../middlewares/deviceAuthMiddleware');
const { createReading } = require('../controllers/readingController');

router.post('/', deviceAuth, createReading);

module.exports = router;
