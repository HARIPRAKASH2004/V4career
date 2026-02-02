const { db } = require('../config/db');

// @desc    Get all announcements
// @route   GET /api/announcements
// @access  Public
const getAnnouncements = async (req, res) => {
    try {
        const snapshot = await db.collection('announcements').orderBy('createdAt', 'desc').get();
        const announcements = snapshot.docs.map(doc => ({ id: doc.id, ...doc.data() }));
        res.status(200).json(announcements);
    } catch (error) {
        res.status(500).json({ message: error.message });
    }
};

// @desc    Create an announcement
// @route   POST /api/announcements
// @access  Private/Admin
const createAnnouncement = async (req, res) => {
    try {
        const { title, content, author, isPinned, isDraft } = req.body;

        if (!title || !content) {
            return res.status(400).json({ message: 'Title and content are required' });
        }

        const newAnnouncement = {
            title,
            content,
            author: author || 'Admin',
            createdAt: new Date().toISOString(),
            isPinned: isPinned || false,
            isDraft: isDraft || false,
        };

        const docRef = await db.collection('announcements').add(newAnnouncement);
        res.status(201).json({ id: docRef.id, ...newAnnouncement });
    } catch (error) {
        res.status(400).json({ message: error.message });
    }
};

// @desc    Update an announcement
// @route   PUT /api/announcements/:id
// @access  Private/Admin
const updateAnnouncement = async (req, res) => {
    try {
        const annRef = db.collection('announcements').doc(req.params.id);
        const doc = await annRef.get();

        if (doc.exists) {
            await annRef.update(req.body);
            const updatedDoc = await annRef.get();
            res.json({ id: updatedDoc.id, ...updatedDoc.data() });
        } else {
            res.status(404).json({ message: 'Announcement not found' });
        }
    } catch (error) {
        res.status(400).json({ message: error.message });
    }
};

// @desc    Delete an announcement
// @route   DELETE /api/announcements/:id
// @access  Private/Admin
const deleteAnnouncement = async (req, res) => {
    try {
        await db.collection('announcements').doc(req.params.id).delete();
        res.json({ message: 'Announcement removed' });
    } catch (error) {
        res.status(500).json({ message: error.message });
    }
};

module.exports = {
    getAnnouncements,
    createAnnouncement,
    updateAnnouncement,
    deleteAnnouncement,
};
