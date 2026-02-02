/**
 * User Collection Schema (Firestore)
 * 
 * Collection Name: 'users'
 * 
 * Fields:
 * - name: String (required)
 * - email: String (required, unique)
 * - password: String (hashed, required)
 * - role: String ('user', 'admin') - default: 'user'
 * - createdAt: ISO String
 * - imageUrl: String (optional)
 * - phone: String (optional)
 * - notificationsEnabled: Boolean (default: true)
 * - appearance: String ('System', 'Light', 'Dark')
 */

const USER_COLLECTION = 'users';

module.exports = { USER_COLLECTION };
