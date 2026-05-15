import '../models/forum_topic_model.dart';
import '../models/forum_reply_model.dart';

// ─── Forum States ──────────────────────────────────────────────
// Each state drives a different UI outcome in BlocBuilder.

abstract class ForumState {}

// Default state before any event is dispatched
class ForumInitial extends ForumState {}

// Shows CircularProgressIndicator while fetching / posting
class ForumLoading extends ForumState {}

// Emitted after FetchTopics or CreateTopic succeeds
class TopicsLoaded extends ForumState {
  final List<ForumTopic> topics;

  TopicsLoaded(this.topics);
}

// Emitted after FetchReplies or AddReply succeeds
class RepliesLoaded extends ForumState {
  final List<ForumReply> replies;

  RepliesLoaded(this.replies);
}

// Generic success message (can be used for post confirmation)
class ForumPostSuccess extends ForumState {
  final String message;

  ForumPostSuccess(this.message);
}

// Emitted on validation failure or Firebase error
class ForumError extends ForumState {
  final String message;

  ForumError(this.message);
}
