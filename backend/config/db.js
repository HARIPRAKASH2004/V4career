const admin = require('firebase-admin');
const fs = require('fs');
const path = require('path');

let db;

const connectDB = () => {
    try {
        const keyPath = path.join(__dirname, '../serviceAccountKey.json');
        if (!fs.existsSync(keyPath)) {
            console.warn('⚠️ WARNING: serviceAccountKey.json not found in backend folder.');
            console.warn('   The server will start, but database calls will fail.');
            console.warn('   Please follow instructions in FIREBASE_SETUP.md to add your key.');
            return;
        }

        const serviceAccount = require(keyPath);

        // Basic validation of the key
        if (!serviceAccount.project_id || !serviceAccount.private_key) {
            console.warn('⚠️ WARNING: serviceAccountKey.json appears invalid or empty.');
            return;
        }

        if (!admin.apps.length) {
            admin.initializeApp({
                credential: admin.credential.cert(serviceAccount)
            });
            console.log(`✅ Firebase Admin Initialized for project: ${serviceAccount.project_id}`);
        }

        db = admin.firestore();

    } catch (error) {
        console.error('❌ Firebase Init Error: ', error.message);
    }
};

// Export a proxy for db that checks if it's initialized
const dbProxy = new Proxy({}, {
    get: function (target, prop) {
        if (!db) {
            throw new Error("Database not initialized. Please add serviceAccountKey.json");
        }
        return db[prop];
    }
});

module.exports = { connectDB, db: dbProxy };
