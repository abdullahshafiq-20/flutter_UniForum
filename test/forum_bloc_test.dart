import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:flutter_uniforum/services/repositories/forum_repository.dart';
import 'package:flutter_uniforum/features/forums/bloc/forum_bloc.dart';
import 'package:flutter_uniforum/features/forums/bloc/forum_event.dart';
import 'package:flutter_uniforum/features/forums/bloc/forum_state.dart';
import 'package:flutter_uniforum/features/forums/models/forum_topic_model.dart';
import 'package:flutter_uniforum/features/forums/models/forum_reply_model.dart';

// ─── Mockito: Mock Repository ──────────────────────────────────
// Instead of calling real Firestore, we create a stub.
// This makes tests fast and independent from the internet/DB.

class MockForumRepository extends Mock implements ForumRepository {}

void main() {
  late MockForumRepository mockRepository;
  late ForumBloc forumBloc;

  setUp(() {
    mockRepository = MockForumRepository();
    forumBloc = ForumBloc(mockRepository);
  });

  tearDown(() {
    forumBloc.close();
  });

  // ── Test 1: FetchTopics emits loading then loaded ─────────────
  test('emits ForumLoading then TopicsLoaded when topics are fetched',
      () async {
    when(mockRepository.fetchTopics()).thenAnswer(
      (_) async => [],
    );

    forumBloc.add(FetchTopics());

    await expectLater(
      forumBloc.stream,
      emitsInOrder([
        isA<ForumLoading>(),
        isA<TopicsLoaded>(),
      ]),
    );
  });

  // ── Test 2: CreateTopic with empty title emits ForumError ─────
  test('emits ForumError when title is empty', () async {
    forumBloc.add(
      CreateTopic(
        ForumTopic(
          id: '',
          title: '', // ← invalid: empty title
          description: 'desc',
          authorId: 'uid',
          authorEmail: 'a@b.com',
          createdAt: DateTime.now(),
        ),
      ),
    );

    await expectLater(
      forumBloc.stream,
      emitsInOrder([
        isA<ForumLoading>(),
        isA<ForumError>(),
      ]),
    );
  });

  // ── Test 3: AddReply with empty message emits ForumError ──────
  test('emits ForumError when reply message is empty', () async {
    forumBloc.add(
      AddReply(
        ForumReply(
          id: '',
          topicId: 'topic123',
          message: '', // ← invalid: empty message
          authorId: 'uid',
          authorEmail: 'a@b.com',
          createdAt: DateTime.now(),
        ),
      ),
    );

    await expectLater(
      forumBloc.stream,
      emitsInOrder([
        isA<ForumLoading>(),
        isA<ForumError>(),
      ]),
    );
  });

  // ── Test 4: FetchReplies emits loading then RepliesLoaded ─────
  test('emits ForumLoading then RepliesLoaded for a topic', () async {
    when(mockRepository.fetchReplies('topic123')).thenAnswer(
      (_) async => [],
    );

    forumBloc.add(FetchReplies('topic123'));

    await expectLater(
      forumBloc.stream,
      emitsInOrder([
        isA<ForumLoading>(),
        isA<RepliesLoaded>(),
      ]),
    );
  });
}
