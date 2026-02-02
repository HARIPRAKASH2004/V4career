const { db } = require('../config/db');

// @desc    Get dashboard stats
// @route   GET /api/admin/stats
// @access  Private/Admin
const getDashboardStats = async (req, res) => {
    try {
        const studentSnapshot = await db.collection('students').get();
        const totalStudents = studentSnapshot.size;

        const pendingSnapshot = await db.collection('students').where('status', '==', 'Pending').get();
        const pendingVerifications = pendingSnapshot.size;

        const sessionSnapshot = await db.collection('sessions').get();
        const activeSessions = sessionSnapshot.size;

        const announcementSnapshot = await db.collection('announcements').get();
        const totalAnnouncements = announcementSnapshot.size;

        res.status(200).json({
            totalStudents,
            pendingVerifications,
            activeSessions,
            totalAnnouncements,
            lastUpdated: new Date().toISOString()
        });
    } catch (error) {
        res.status(500).json({ message: error.message });
    }
};

module.exports = {
    getDashboardStats
};
