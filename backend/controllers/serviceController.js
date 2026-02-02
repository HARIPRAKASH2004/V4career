const { db } = require('../config/db');

// @desc    Get all services
// @route   GET /api/services
// @access  Public
const getServices = async (req, res) => {
    try {
        const snapshot = await db.collection('services').get();
        const services = snapshot.docs.map(doc => ({ id: doc.id, ...doc.data() }));
        res.status(200).json(services);
    } catch (error) {
        res.status(500).json({ message: error.message });
    }
};

// @desc    Add a service
// @route   POST /api/services
// @access  Private/Admin
const addService = async (req, res) => {
    try {
        const docRef = await db.collection('services').add(req.body);
        res.status(201).json({ id: docRef.id, ...req.body });
    } catch (error) {
        res.status(400).json({ message: error.message });
    }
};

// @desc    Update a service
// @route   PUT /api/services/:id
// @access  Private/Admin
const updateService = async (req, res) => {
    try {
        const serviceRef = db.collection('services').doc(req.params.id);
        const doc = await serviceRef.get();
        if (doc.exists) {
            await serviceRef.update(req.body);
            res.json({ id: req.params.id, ...req.body });
        } else {
            res.status(404).json({ message: 'Service not found' });
        }
    } catch (error) {
        res.status(400).json({ message: error.message });
    }
};

module.exports = {
    getServices,
    addService,
    updateService,
};
