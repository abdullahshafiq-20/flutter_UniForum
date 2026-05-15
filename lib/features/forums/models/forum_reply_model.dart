// ─── Forum Reply Model ─────────────────────────────────────────
// Represents a reply to a forum topic, stored in a
// subcollection under topics/{topicId}/replies.
// Includes author info and timestamp for display.

class ForumReply {
  final String id;
  final String topicId;
  final String message;
  final String authorId;
  final String authorEmail;
  final DateTime createdAt;

  ForumReply({
    required this.id,
    required this.topicId,
    required this.message,
    required this.authorId,
    required this.authorEmail,
    required this.createdAt,
  });

  // Deserialize from Firestore subcollection snapshot
  factory ForumReply.fromMap(String id, Map<String, dynamic> map) {
    return ForumReply(
      id: id,
      topicId: map['topicId'],
      message: map['message'],
      authorId: map['authorId'],
      authorEmail: map['authorEmail'],
      createdAt: map['createdAt'].toDate(),
    );
  }

  // Serialize for writing to Firestore subcollection
  Map<String, dynamic> toMap() {
    return {
      'topicId': topicId,
      'message': message,
      'authorId': authorId,
      'authorEmail': authorEmail,
      'createdAt': createdAt,
    };
  }
}
