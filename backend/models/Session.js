/**
 * Session Collection Schema (Firestore)
 * 
 * Collection Name: 'sessions'
 * 
 * Fields:
 * - id: String (Custom ID e.g. REG-123)
 * - studentName: String
 * - role: String (Service Name)
 * - interviewer: String
 * - round: String
 * - platform: String
 * - duration: String
 * - time: String
 * - date: Date/String
 * - status: String ('Pending', 'Approved', 'Cancelled', 'Completed')
 * - statusColor: Number (HEX color)
 * - imageUrl: String
 * - notes: String
 * - meetingLink: String
 * - createdAt: ISO String
 */

const SESSION_COLLECTION = 'sessions';

module.exports = { SESSION_COLLECTION };
