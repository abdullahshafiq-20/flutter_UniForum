import 'package:cloud_firestore/cloud_firestore.dart';
import '../../features/forums/models/forum_topic_model.dart';
import '../../features/forums/models/forum_reply_model.dart';

// ─── Firestore Forum Service ───────────────────────────────────
// Direct wrapper around Firestore SDK calls.
// Replies are stored as a subcollection: topics/{id}/replies

class FirestoreForumService {
  final FirebaseFirestore firestore;

  FirestoreForumService(this.firestore);

  // ── Topics ───────────────────────────────────────────────────

  Future<void> createTopic(ForumTopic topic) async {
    await firestore.collection('topics').add(topic.toMap());
  }

  Future<List<ForumTopic>> fetchTopics() async {
    final snapshot = await firestore
        .collection('topics')
        .orderBy('createdAt', descending: true)
        .get();

    return snapshot.docs.map((doc) {
      return ForumTopic.fromMap(doc.id, doc.data());
    }).toList();
  }

  // ── Replies (subcollection under each topic) ─────────────────

  Future<void> addReply(ForumReply reply) async {
    await firestore
        .collection('topics')
        .doc(reply.topicId)
        .collection('replies')
        .add(reply.toMap());
  }

  Future<List<ForumReply>> fetchReplies(String topicId) async {
    final snapshot = await firestore
        .collection('topics')
        .doc(topicId)
        .collection('replies')
        .orderBy('createdAt')
        .get();

    return snapshot.docs.map((doc) {
      return ForumReply.fromMap(doc.id, doc.data());
    }).toList();
  }
}
