import 'package:flutter_bloc/flutter_bloc.dart';
import 'forum_event.dart';
import 'forum_state.dart';
import '../../../services/repositories/forum_repository.dart';

// ─── Forum BLoC ────────────────────────────────────────────────
// Handles all forum logic: fetch topics, create topic,
// fetch replies, add reply.
// Validates inputs BEFORE calling the repository.
// Emits ForumLoading while waiting for Firestore.

class ForumBloc extends Bloc<ForumEvent, ForumState> {
  final ForumRepository repository;

  ForumBloc(this.repository) : super(ForumInitial()) {
    on<FetchTopics>(_fetchTopics);
    on<CreateTopic>(_createTopic);
    on<FetchReplies>(_fetchReplies);
    on<AddReply>(_addReply);
  }

  // ── Fetch all topics (ordered by createdAt desc) ─────────────
  Future<void> _fetchTopics(
    FetchTopics event,
    Emitter<ForumState> emit,
  ) async {
    emit(ForumLoading());
    try {
      final topics = await repository.fetchTopics();
      emit(TopicsLoaded(topics));
    } catch (e) {
      emit(ForumError(e.toString()));
    }
  }

  // ── Create new topic + re-fetch list ─────────────────────────
  Future<void> _createTopic(
    CreateTopic event,
    Emitter<ForumState> emit,
  ) async {
    emit(ForumLoading());

    // Validation: title and description must not be empty
    if (event.topic.title.isEmpty || event.topic.description.isEmpty) {
      emit(ForumError('Title and description are required'));
      return;
    }

    try {
      await repository.createTopic(event.topic);
      final topics = await repository.fetchTopics();
      emit(TopicsLoaded(topics));
    } catch (e) {
      emit(ForumError(e.toString()));
    }
  }

  // ── Fetch replies for a specific topic ───────────────────────
  Future<void> _fetchReplies(
    FetchReplies event,
    Emitter<ForumState> emit,
  ) async {
    emit(ForumLoading());
    try {
      final replies = await repository.fetchReplies(event.topicId);
      emit(RepliesLoaded(replies));
    } catch (e) {
      emit(ForumError(e.toString()));
    }
  }

  // ── Add reply + re-fetch replies for that topic ──────────────
  Future<void> _addReply(
    AddReply event,
    Emitter<ForumState> emit,
  ) async {
    emit(ForumLoading());

    // Validation: reply message must not be empty
    if (event.reply.message.isEmpty) {
      emit(ForumError('Reply message is required'));
      return;
    }

    try {
      await repository.addReply(event.reply);
      final replies = await repository.fetchReplies(event.reply.topicId);
      emit(RepliesLoaded(replies));
    } catch (e) {
      emit(ForumError(e.toString()));
    }
  }
}
