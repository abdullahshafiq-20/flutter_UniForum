// ─── Forum Topic Model ─────────────────────────────────────────
// Represents a single forum topic stored in Firestore.
// Includes author info and timestamps for display.

class ForumTopic {
  final String id;
  final String title;
  final String description;
  final String authorId;
  final String authorEmail;
  final DateTime createdAt;

  ForumTopic({
    required this.id,
    required this.title,
    required this.description,
    required this.authorId,
    required this.authorEmail,
    required this.createdAt,
  });

  // Deserialize from Firestore document snapshot
  factory ForumTopic.fromMap(String id, Map<String, dynamic> map) {
    return ForumTopic(
      id: id,
      title: map['title'],
      description: map['description'],
      authorId: map['authorId'],
      authorEmail: map['authorEmail'],
      createdAt: map['createdAt'].toDate(),
    );
  }

  // Serialize for saving to Firestore
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'authorId': authorId,
      'authorEmail': authorEmail,
      'createdAt': createdAt,
    };
  }
}
