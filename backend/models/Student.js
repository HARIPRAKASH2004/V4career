/**
 * Student Collection Schema (Firestore)
 * 
 * Collection Name: 'students'
 * 
 * Fields:
 * - id: String (Custom ID or auto-gen)
 * - name: String (required)
 * - course: String (required)
 * - email: String (required)
 * - phone: String
 * - status: String ('Pending', 'Active', 'Deactivated')
 * - statusInfo: String
 * - image: String (URL)
 * - dob: String
 * - gender: String
 * - location: String
 * - qualification: String
 * - university: String
 * - passingYear: String
 * - interests: Array<String>
 * - completionPercentage: Number
 * - createdAt: ISO String
 */

const STUDENT_COLLECTION = 'students';

module.exports = { STUDENT_COLLECTION };
