const express = require('express');
const router = express.Router();
const { getEngagementReport, getPerformanceReport } = require('../controllers/reportController');
const { protect, admin } = require('../middleware/authMiddleware');

router.get('/engagement', protect, admin, getEngagementReport);
router.get('/performance', protect, admin, getPerformanceReport);

module.exports = router;
