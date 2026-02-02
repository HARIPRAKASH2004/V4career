/**
 * Announcement Collection Schema (Firestore)
 * 
 * Collection Name: 'announcements'
 * 
 * Fields:
 * - title: String
 * - content: String
 * - author: String
 * - timeText: String
 * - createdAt: ISO String
 * - isPinned: Boolean
 * - isDraft: Boolean
 * - iconBgColor: Number (HEX)
 * - iconCodePoint: Number
 */

const ANNOUNCEMENT_COLLECTION = 'announcements';

module.exports = { ANNOUNCEMENT_COLLECTION };
