import '../models/forum_topic_model.dart';
import '../models/forum_reply_model.dart';

// ─── Forum Events ──────────────────────────────────────────────
// Represents all possible user-triggered actions for forums.

abstract class ForumEvent {}

// Triggered on forum list page load to fetch all topics
class FetchTopics extends ForumEvent {}

// Triggered when user submits the Create Topic form
class CreateTopic extends ForumEvent {
  final ForumTopic topic;

  CreateTopic(this.topic);
}

// Triggered when user opens a topic detail page
class FetchReplies extends ForumEvent {
  final String topicId;

  FetchReplies(this.topicId);
}

// Triggered when user submits a reply in topic detail page
class AddReply extends ForumEvent {
  final ForumReply reply;

  AddReply(this.reply);
}
