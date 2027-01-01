import 'dart:typed_data';

import 'package:server/src/generated/protocol.dart';
import 'package:server/src/services/voice_profile_service.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Echo endpoints', (sessionBuilder, endpoints) {
    const userA = '550e8400-e29b-41d4-a716-446655440000';
    const userB = '6ba7b810-9dad-11d1-80b4-00c04fd430c8';

    late Session session;
    late TestSessionBuilder asUserA;
    late TestSessionBuilder asUserB;

    setUp(() async {
      session = sessionBuilder.build();
      asUserA = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(userA, {}),
      );
      asUserB = sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(userB, {}),
      );

      await AuthUser.db.insert(session, [
        AuthUser(
          id: UuidValue.fromString(userA),
          scopeNames: {},
        ),
        AuthUser(
          id: UuidValue.fromString(userB),
          scopeNames: {},
        ),
      ]);
    });

    test('createNote stores a titled note for the signed-in user', () async {
      final note = await endpoints.voiceNote.createNote(
        asUserA,
        'Ship the Echo demo before Friday. Keep the UI dark.',
        ['demo', 'work'],
      );

      expect(note.title, 'Ship the Echo demo before Friday.');
      expect(note.userId.uuid, userA);
      expect(note.tags, containsAll(['demo', 'work']));
      expect(note.isProcessed, isTrue);

      final listed = await endpoints.voiceNote.listNotes(asUserA);
      expect(listed, hasLength(1));
      expect(listed.first.id, note.id);
    });

    test('unauthenticated createNote is rejected', () async {
      await expectLater(
        endpoints.voiceNote.createNote(sessionBuilder, 'hello', []),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
    });

    test('users cannot delete another user\'s note', () async {
      final note = await endpoints.voiceNote.createNote(
        asUserA,
        'Private reminder',
        [],
      );

      await expectLater(
        endpoints.voiceNote.deleteNote(asUserB, note.id!),
        throwsA(isA<EchoException>()),
      );

      final remaining = await endpoints.voiceNote.listNotes(asUserA);
      expect(remaining, hasLength(1));
    });

    test('deleteNote removes an owned note', () async {
      final note = await endpoints.voiceNote.createNote(
        asUserA,
        'Delete me',
        [],
      );

      await endpoints.voiceNote.deleteNote(asUserA, note.id!);
      final remaining = await endpoints.voiceNote.listNotes(asUserA);
      expect(remaining, isEmpty);
    });

    test(
      'streamNotes delivers create and delete events to the owner',
      () async {
        final stream = endpoints.voiceNote.streamNotes(asUserA);
        await flushEventQueue();

        final createdFuture = stream.first;
        final note = await endpoints.voiceNote.createNote(
          asUserA,
          'Live update',
          ['inbox'],
        );
        final created = await createdFuture.timeout(const Duration(seconds: 5));
        expect(created.type, VoiceNoteEventType.created);
        expect(created.noteId, note.id);

        final deletedStream = endpoints.voiceNote.streamNotes(asUserA);
        await flushEventQueue();
        final deletedFuture = deletedStream.first;
        await endpoints.voiceNote.deleteNote(asUserA, note.id!);
        final deleted = await deletedFuture.timeout(const Duration(seconds: 5));
        expect(deleted.type, VoiceNoteEventType.deleted);
        expect(deleted.noteId, note.id);
      },
    );

    test(
      'tts falls back to the browser when Fish Audio is not configured',
      () async {
        final result = await endpoints.tts.tts(
          asUserA,
          'Hello from Echo',
          null,
        );
        expect(result.useBrowserFallback, isTrue);
        expect(result.audioBase64, isNull);
        expect(result.fallbackReason, contains('browser'));
      },
    );

    test(
      'triggerEmailWorkflow reports a missing webhook without exposing secrets',
      () async {
        final note = await endpoints.voiceNote.createNote(
          asUserA,
          'Email this note',
          [],
        );

        final result = await endpoints.automation.triggerEmailWorkflow(
          asUserA,
          note.id!,
        );
        expect(result.success, isFalse);
        expect(result.message, contains('n8n webhook'));
      },
    );

    test('cloneVoice assigns a labeled demo voice id', () async {
      final audio = ByteData.sublistView(
        Uint8List.fromList(List.filled(64, 1)),
      );
      final result = await endpoints.voiceClone.cloneVoice(asUserA, audio);
      expect(result.isDemo, isTrue);
      expect(result.profile.fishAudioVoiceId, VoiceProfileService.demoVoiceId);
      expect(result.message.toLowerCase(), contains('not a real cloned voice'));
    });
  });
}
