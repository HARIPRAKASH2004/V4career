const { db } = require('../config/db');

// @desc    Get current user profile
// @route   GET /api/users/profile
// @access  Private
const getUserProfile = async (req, res) => {
    try {
        const userDoc = await db.collection('users').doc(req.user.id).get();
        if (userDoc.exists) {
            const userData = userDoc.data();
            delete userData.password;
            res.json({ id: userDoc.id, ...userData });
        } else {
            res.status(404).json({ message: 'User not found' });
        }
    } catch (error) {
        res.status(500).json({ message: error.message });
    }
};

// @desc    Update user profile
// @route   PUT /api/users/profile
// @access  Private
const updateUserProfile = async (req, res) => {
    try {
        const userRef = db.collection('users').doc(req.user.id);
        const doc = await userRef.get();

        if (doc.exists) {
            const updates = { ...req.body };
            // Security: Don't allow updating sensitive fields here
            delete updates.password;
            delete updates.role;
            delete updates.email;

            await userRef.update(updates);
            const updatedDoc = await userRef.get();
            const result = updatedDoc.data();
            delete result.password;
            res.json({ id: updatedDoc.id, ...result });
        } else {
            res.status(404).json({ message: 'User not found' });
        }
    } catch (error) {
        res.status(400).json({ message: error.message });
    }
};

module.exports = {
    getUserProfile,
    updateUserProfile,
};
