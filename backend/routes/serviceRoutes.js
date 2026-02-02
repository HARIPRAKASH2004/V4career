const express = require('express');
const router = express.Router();
const { getServices, addService, updateService } = require('../controllers/serviceController');
const { protect, admin } = require('../middleware/authMiddleware');

router.route('/')
    .get(getServices)
    .post(protect, admin, addService);

router.route('/:id')
    .put(protect, admin, updateService);

module.exports = router;
