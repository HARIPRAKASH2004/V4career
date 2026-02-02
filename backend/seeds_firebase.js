const fs = require('fs');
const path = require('path');
const admin = require('firebase-admin');
const bcrypt = require('bcryptjs');

const keyPath = path.join(__dirname, './serviceAccountKey.json');

if (!fs.existsSync(keyPath)) {
    console.error('❌ Error: serviceAccountKey.json not found!');
    console.log('Please place your Firebase Service Account key in the backend folder.');
    process.exit(1);
}

const serviceAccount = require(keyPath);

// Init Firebase standalone for seeding
if (!admin.apps.length) {
    admin.initializeApp({
        credential: admin.credential.cert(serviceAccount)
    });
}
const db = admin.firestore();

const seedData = async () => {
    try {
        console.log('🚀 Seeding data to Firebase...');

        // 1. Seed Admin
        const usersRef = db.collection('users');
        const adminSnapshot = await usersRef.where('email', '==', 'admin@v4career.com').get();

        if (adminSnapshot.empty) {
            const salt = await bcrypt.genSalt(10);
            const hashedPassword = await bcrypt.hash('admin123', salt);
            await usersRef.add({
                name: 'Super Admin',
                email: 'admin@v4career.com',
                password: hashedPassword,
                role: 'admin',
                createdAt: new Date().toISOString()
            });
            console.log('✅ Admin user created');
        } else {
            console.log('ℹ️ Admin user already exists');
        }

        // 2. Seed Services
        const servicesRef = db.collection('services');
        const serviceSnapshot = await servicesRef.get();

        if (serviceSnapshot.empty) {
            const initialServices = [
                { name: 'Resume Building', category: 'Career', isAvailable: true },
                { name: 'Mock Interviews', category: 'Preparation', isAvailable: true },
                { name: 'Placement Assistance', category: 'Career', isAvailable: true },
                { name: 'Skill Development', category: 'Training', isAvailable: true }
            ];

            for (const service of initialServices) {
                await servicesRef.add({ ...service, createdAt: new Date().toISOString() });
            }
            console.log('✅ Initial services seeded');
        } else {
            console.log('ℹ️ Services already seeded');
        }

        console.log('✨ Seeding complete!');
        process.exit();
    } catch (error) {
        console.error(`❌ Error during seeding: ${error.message}`);
        process.exit(1);
    }
};

seedData();
