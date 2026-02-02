const { db } = require('../config/db');

// @desc    Get all students
// @route   GET /api/students
// @access  Private/Admin
const getStudents = async (req, res) => {
    try {
        const snapshot = await db.collection('students').orderBy('createdAt', 'desc').get();
        const students = snapshot.docs.map(doc => ({ id: doc.id, ...doc.data() })); // Map Firestore docs
        res.status(200).json(students);
    } catch (error) {
        res.status(500).json({ message: error.message });
    }
};

// @desc    Add a student
// @route   POST /api/students
// @access  Private/Admin
const addStudent = async (req, res) => {
    try {
        const studentData = {
            ...req.body,
            createdAt: new Date().toISOString()
        };

        // Use custom ID if provided, else auto-gen
        if (studentData.id) {
            await db.collection('students').doc(studentData.id).set(studentData);
            res.status(201).json(studentData);
        } else {
            const docRef = await db.collection('students').add(studentData);
            res.status(201).json({ id: docRef.id, ...studentData });
        }
    } catch (error) {
        res.status(400).json({ message: error.message });
    }
};

// @desc    Update student status
// @route   PUT /api/students/:id
// @access  Private/Admin
const updateStudentStatus = async (req, res) => {
    try {
        const studentRef = db.collection('students').doc(req.params.id);
        const doc = await studentRef.get();

        if (doc.exists) {
            const updates = {};
            if (req.body.status) updates.status = req.body.status;
            if (req.body.statusInfo) updates.statusInfo = req.body.statusInfo;

            await studentRef.update(updates);
            const updatedDoc = await studentRef.get();
            res.json({ id: updatedDoc.id, ...updatedDoc.data() });
        } else {
            // Logic if we query by 'id' field instead of document ID
            // Assuming for now :id is doc ID. If it is custom 'id' field, we need query.
            // Let's support custom query first as fallback
            const querySnapshot = await db.collection('students').where('id', '==', req.params.id).get();
            if (!querySnapshot.empty) {
                const docId = querySnapshot.docs[0].id;
                const updates = {};
                if (req.body.status) updates.status = req.body.status;
                if (req.body.statusInfo) updates.statusInfo = req.body.statusInfo;
                await db.collection('students').doc(docId).update(updates);
                res.json({ message: 'Updated successfully' });
            } else {
                res.status(404).json({ message: 'Student not found' });
            }
        }
    } catch (error) {
        res.status(404).json({ message: error.message });
    }
};

// @desc    Delete student
// @route   DELETE /api/students/:id
// @access  Private/Admin
const deleteStudent = async (req, res) => {
    try {
        // Try delete by doc ID
        await db.collection('students').doc(req.params.id).delete();

        // Ideally we should check if it existed, but Firestore delete is idempotent if not dealing with subcollections
        // Let's generic query delete too to be safe for custom IDs
        const querySnapshot = await db.collection('students').where('id', '==', req.params.id).get();
        if (!querySnapshot.empty) {
            querySnapshot.forEach(async (doc) => await doc.ref.delete());
        }

        res.json({ message: 'Student removed' });
    } catch (error) {
        res.status(500).json({ message: error.message });
    }
};

module.exports = {
    getStudents,
    addStudent,
    updateStudentStatus,
    deleteStudent,
};
