const express = require('express');
const router = express.Router();
const { getStudents, addStudent, updateStudentStatus, deleteStudent } = require('../controllers/studentController');
const { protect, admin } = require('../middleware/authMiddleware');

router.route('/')
    .get(protect, admin, getStudents)
    .post(protect, admin, addStudent);

router.route('/:id')
    .put(protect, admin, updateStudentStatus)
    .delete(protect, admin, deleteStudent);

module.exports = router;
