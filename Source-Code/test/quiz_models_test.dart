import 'package:flutter_test/flutter_test.dart';

import 'package:mindora/models/heritage_category.dart';
import 'package:mindora/models/quiz_attempt.dart';
import 'package:mindora/models/quiz_question.dart';

void main() {
  group('QuizQuestion model', () {
    test('supports multipleChoice and all difficulty tiers', () {
      const q = QuizQuestion.multipleChoice(
        id: 'qq_mc_01',
        prompt: 'Who built the Sun Temple at Konark?',
        options: <String>[
          'Narasimhadeva I',
          'Ashoka',
          'Krishnadevaraya',
          'Harsha',
        ],
        correctIndex: 0,
        explanation: 'Built in the 13th century CE by King Narasimhadeva I.',
        difficulty: QuizDifficulty.hard,
        category: HeritageCategory.indianHeritage,
        region: 'South Asia',
        era: '13th Century CE',
        tags: <String>['konark', 'odisha'],
      );

      expect(q.isMultipleChoice, isTrue);
      expect(q.isTrueFalse, isFalse);
      expect(q.difficulty, QuizDifficulty.hard);
      expect(q.difficulty.label, 'Hard');
      expect(q.difficulty.baseXp, 25);
      expect(q.correctAnswer, 'Narasimhadeva I');
      expect(q.isCorrectSelection(0), isTrue);
      expect(q.isCorrectSelection(2), isFalse);

      final roundTrip = QuizQuestion.fromJson(q.toJson());
      expect(roundTrip, q);
      expect(roundTrip.type, QuizQuestionType.multipleChoice);
      expect(roundTrip.difficulty, QuizDifficulty.hard);
      expect(roundTrip.category, HeritageCategory.indianHeritage);
    });

    test('supports trueFalse convenience constructor and JSON parsing', () {
      const q = QuizQuestion.trueFalse(
        id: 'qq_tf_01',
        prompt: 'Machu Picchu was built by the Inca civilization.',
        answer: true,
        explanation: 'Machu Picchu was constructed in the 15th century by the Inca.',
        difficulty: QuizDifficulty.easy,
        category: HeritageCategory.worldMonuments,
      );

      expect(q.isTrueFalse, isTrue);
      expect(q.options, <String>['True', 'False']);
      expect(q.correctAnswer, 'True');
      expect(q.isCorrectSelection(0), isTrue);
      expect(q.isCorrectSelection(1), isFalse);
      expect(q.difficulty.label, 'Easy');

      // Also verifies tolerance for "trueflase" typo variant in external JSON.
      expect(
        QuizQuestionType.fromName('trueflase'),
        QuizQuestionType.trueFalse,
      );

      final roundTrip = QuizQuestion.fromJson(q.toJson());
      expect(roundTrip, q);
      expect(roundTrip.type, QuizQuestionType.trueFalse);
      expect(roundTrip.difficulty, QuizDifficulty.easy);
    });
  });

  group('QuizAttempt model', () {
    test('supports practice, timed, and mistakesReview modes and summary stats',
        () {
      expect(QuizMode.practice.label, 'Practice');
      expect(QuizMode.practice.isPractice, isTrue);
      expect(QuizMode.timed.label, 'Timed Challenge');
      expect(QuizMode.timed.isTimed, isTrue);
      expect(QuizMode.mistakesReview.label, 'Mistakes Review');
      expect(QuizMode.mistakesReview.isMistakesReview, isTrue);

      final started = DateTime.utc(2026, 12, 24, 12, 0, 0);
      final completed = DateTime.utc(2026, 12, 24, 12, 1, 30);

      final attempt = QuizAttempt(
        id: 'attempt_01',
        mode: QuizMode.timed,
        categoryId: HeritageCategory.indianHeritage.id,
        difficultyFilter: QuizDifficulty.medium,
        questionTypeFilter: QuizQuestionType.multipleChoice,
        startedAt: started,
        completedAt: completed,
        timeLimitSeconds: 20,
        xpEarned: 35,
        answers: const <QuestionAnswerRecord>[
          QuestionAnswerRecord(
            questionId: 'qq_1',
            selectedIndex: 0,
            correctIndex: 0,
            isCorrect: true,
            difficulty: QuizDifficulty.medium,
            questionType: QuizQuestionType.multipleChoice,
            timeSpentSeconds: 8,
          ),
          QuestionAnswerRecord(
            questionId: 'qq_2',
            selectedIndex: 1,
            correctIndex: 0,
            isCorrect: false,
            difficulty: QuizDifficulty.hard,
            questionType: QuizQuestionType.trueFalse,
            timeSpentSeconds: 12,
          ),
        ],
      );

      expect(attempt.totalQuestions, 2);
      expect(attempt.correctCount, 1);
      expect(attempt.wrongCount, 1);
      expect(attempt.missedQuestionIds, <String>['qq_2']);
      expect(attempt.accuracyPercent, 50);
      expect(attempt.isCompleted, isTrue);
      expect(attempt.duration.inSeconds, 90);

      final roundTrip = QuizAttempt.fromJson(attempt.toJson());
      expect(roundTrip, attempt);
      expect(roundTrip.mode, QuizMode.timed);
      expect(roundTrip.difficultyFilter, QuizDifficulty.medium);
      expect(roundTrip.questionTypeFilter, QuizQuestionType.multipleChoice);
      expect(roundTrip.answers.length, 2);
      expect(roundTrip.missedQuestionIds, <String>['qq_2']);
    });
  });
}
