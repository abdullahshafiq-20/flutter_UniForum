import '../firestore_forum_service.dart';
import '../../features/forums/models/forum_topic_model.dart';
import '../../features/forums/models/forum_reply_model.dart';

// ─── Forum Repository ──────────────────────────────────────────
// Sits between the ForumBloc and the FirestoreForumService.
// This layer allows easy mocking in unit tests with Mockito.

class ForumRepository {
  final FirestoreForumService forumService;

  ForumRepository(this.forumService);

  Future<void> createTopic(ForumTopic topic) {
    return forumService.createTopic(topic);
  }

  Future<List<ForumTopic>> fetchTopics() {
    return forumService.fetchTopics();
  }

  Future<void> addReply(ForumReply reply) {
    return forumService.addReply(reply);
  }

  Future<List<ForumReply>> fetchReplies(String topicId) {
    return forumService.fetchReplies(topicId);
  }
}
