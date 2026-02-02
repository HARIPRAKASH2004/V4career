const express = require('express');
const router = express.Router();
const {
    createSession,
    getSessions,
    updateSession,
    deleteSession
} = require('../controllers/sessionController');
const { protect } = require('../middleware/authMiddleware');

router.route('/')
    .post(protect, createSession)
    .get(protect, getSessions);

router.route('/:id')
    .put(protect, updateSession)
    .delete(protect, deleteSession);

module.exports = router;
