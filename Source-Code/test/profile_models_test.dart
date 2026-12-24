import 'package:flutter_test/flutter_test.dart';

import 'package:mindora/models/heritage_badge.dart';
import 'package:mindora/models/learner_profile.dart';
import 'package:mindora/models/quiz_attempt.dart';
import 'package:mindora/models/scoreboard_entry.dart';

void main() {
  group('LearnerProfile model', () {
    test('provides exactly 6 avatar options', () {
      expect(LearnerAvatar.options.length, 6);
      expect(
        LearnerAvatar.options.map((a) => a.id).toSet().length,
        6,
      );
      expect(LearnerAvatar.fromId('scholar'), LearnerAvatar.scholar);
    });

    test('supports optional 4-digit PIN and JSON serialization', () {
      expect(LearnerProfile.isValidPin('0429'), isTrue);
      expect(LearnerProfile.isValidPin('123'), isFalse);
      expect(LearnerProfile.isValidPin('12ab'), isFalse);
      expect(LearnerProfile.isValidPin('12345'), isFalse);

      final now = DateTime.utc(2026, 12, 24, 12, 30, 0);
      final profile = LearnerProfile(
        id: 'learner_01',
        displayName: 'Ananya',
        avatar: LearnerAvatar.scholar,
        pin: '2048',
        totalXp: 240,
        streakCount: 4,
        createdAt: now,
        lastActiveAt: now,
      );

      expect(profile.isGuest, isFalse);
      expect(profile.hasPin, isTrue);
      expect(profile.verifyPin('2048'), isTrue);
      expect(profile.verifyPin('9999'), isFalse);

      final roundTrip = LearnerProfile.fromJson(profile.toJson());
      expect(roundTrip, profile);
      expect(roundTrip.displayName, 'Ananya');
      expect(roundTrip.avatar, LearnerAvatar.scholar);
      expect(roundTrip.pin, '2048');
      expect(roundTrip.hasPin, isTrue);

      final withoutPin = profile.copyWith(clearPin: true);
      expect(withoutPin.hasPin, isFalse);
      expect(withoutPin.verifyPin('anything'), isTrue);
    });

    test('supports guest mode without PIN', () {
      final guest = LearnerProfile.guest(
        createdAt: DateTime.utc(2026, 12, 24),
      );

      expect(guest.isGuest, isTrue);
      expect(guest.hasPin, isFalse);
      expect(guest.pin, isNull);
      expect(guest.avatar, LearnerAvatar.navigator);
      expect(guest.verifyPin(''), isTrue);

      final roundTrip = LearnerProfile.fromJson(guest.toJson());
      expect(roundTrip, guest);
      expect(roundTrip.isGuest, isTrue);
      expect(roundTrip.hasPin, isFalse);
    });
  });

  group('ScoreboardEntry model', () {
    test('calculates accuracy and serializes cleanly to JSON', () {
      final entry = ScoreboardEntry(
        id: 'score_01',
        learnerId: 'learner_01',
        displayName: 'Ananya',
        avatar: LearnerAvatar.chronicler,
        isGuest: false,
        mode: QuizMode.timed,
        categoryId: 'indian_heritage',
        score: 8,
        totalQuestions: 10,
        xpEarned: 140,
        durationSeconds: 75,
        achievedAt: DateTime.utc(2026, 12, 24, 12, 32, 0),
      );

      expect(entry.accuracy, closeTo(0.8, 0.0001));
      expect(entry.accuracyPercent, 80);

      final roundTrip = ScoreboardEntry.fromJson(entry.toJson());
      expect(roundTrip, entry);
      expect(roundTrip.avatar, LearnerAvatar.chronicler);
      expect(roundTrip.mode, QuizMode.timed);
      expect(roundTrip.score, 8);
      expect(roundTrip.totalQuestions, 10);
      expect(roundTrip.xpEarned, 140);
    });
  });

  group('HeritageBadge model', () {
    test('provides badge catalog and JSON serialization', () {
      expect(HeritageBadge.catalog.length, 4);

      final unlockedAt = DateTime.utc(2026, 12, 24, 12, 35, 0);
      final badge = HeritageBadge.catalog.first.copyWith(
        isUnlocked: true,
        unlockedAt: unlockedAt,
      );

      expect(badge.tier.label, 'Bronze');
      expect(badge.isUnlocked, isTrue);

      final roundTrip = HeritageBadge.fromJson(badge.toJson());
      expect(roundTrip, badge);
      expect(roundTrip.title, 'First Journey');
      expect(roundTrip.tier, BadgeTier.bronze);
      expect(roundTrip.isUnlocked, isTrue);
      expect(roundTrip.unlockedAt, unlockedAt);
    });
  });
}
