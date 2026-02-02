const { db } = require('../config/db');

// @desc    Create new session
// @route   POST /api/sessions
// @access  Private
const createSession = async (req, res) => {
    try {
        const sessionData = {
            ...req.body,
            createdAt: new Date().toISOString()
        };

        if (sessionData.id) {
            // Ideally utilize custom ID as doc ID to prevent dupes easily
            // But keeping it flexible
            await db.collection('sessions').doc(sessionData.id).set(sessionData);
            res.status(201).json(sessionData);
        } else {
            await db.collection('sessions').add(sessionData);
            res.status(201).json(sessionData);
        }
    } catch (error) {
        res.status(400).json({ message: error.message });
    }
};

// @desc    Get all sessions
// @route   GET /api/sessions
// @access  Private
const getSessions = async (req, res) => {
    try {
        const snapshot = await db.collection('sessions').orderBy('createdAt', 'desc').get();
        const sessions = snapshot.docs.map(doc => ({ id: doc.id, ...doc.data() }));
        res.status(200).json(sessions);
    } catch (error) {
        res.status(500).json({ message: error.message });
    }
};

// @desc    Update session status/details
// @route   PUT /api/sessions/:id
// @access  Private
const updateSession = async (req, res) => {
    try {
        const sessionRef = db.collection('sessions').doc(req.params.id);
        const doc = await sessionRef.get();

        if (doc.exists) {
            await sessionRef.update(req.body);
            const updatedDoc = await sessionRef.get();
            res.json({ id: updatedDoc.id, ...updatedDoc.data() });
        } else {
            // Support custom ID query fallback
            const snapshot = await db.collection('sessions').where('id', '==', req.params.id).get();
            if (!snapshot.empty) {
                const docId = snapshot.docs[0].id;
                await db.collection('sessions').doc(docId).update(req.body);
                res.json({ message: 'Session updated' });
            } else {
                res.status(404).json({ message: 'Session not found' });
            }
        }
    } catch (error) {
        res.status(400).json({ message: error.message });
    }
};

// @desc    Delete a session
// @route   DELETE /api/sessions/:id
// @access  Private
const deleteSession = async (req, res) => {
    try {
        await db.collection('sessions').doc(req.params.id).delete();

        // Also check for custom ID
        const snapshot = await db.collection('sessions').where('id', '==', req.params.id).get();
        if (!snapshot.empty) {
            snapshot.forEach(async (doc) => await doc.ref.delete());
        }

        res.json({ message: 'Session removed' });
    } catch (error) {
        res.status(500).json({ message: error.message });
    }
};

module.exports = {
    createSession,
    getSessions,
    updateSession,
    deleteSession,
};
