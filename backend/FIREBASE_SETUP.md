# 🔥 Firestore Setup Instructions

To connect your **V4Career** backend to your Firestore database, you strictly need to provide the Admin Credentials.

## Step 1: Get the Key
1. Go to the [Firebase Console](https://console.firebase.google.com/).
2. Select your project **"V4career"**.
3. Click the ⚙️ **Gear Icon** (Settings) -> **Project Settings**.
4. Go to the **Service accounts** tab.
5. Click **Generate new private key**.
6. A JSON file will download to your computer.

## Step 2: Install the Key
1. Rename the downloaded file to: `serviceAccountKey.json`
2. Move/Copy this file into the `backend/` folder of this project:
   - Path: `d:\V4career\backend\serviceAccountKey.json`

## Step 3: Restart Server
Once the file is in place, restart the backend:
```bash
cd backend
npm start
```

## Step 4: Seed Data (Optional)
To verify connection and create the initial Admin user:
```bash
node seeds_firebase.js
```

---
*If you do not see "Firebase Admin Initialized" in the terminal, the key is invalid or missing.*
