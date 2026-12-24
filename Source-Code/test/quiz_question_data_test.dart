import 'package:flutter_test/flutter_test.dart';

import 'package:mindora/data/heritage_topics_data.dart';
import 'package:mindora/data/quiz_question_data.dart';
import 'package:mindora/models/quiz_question.dart';

void main() {
  group('quiz_question_data catalog integrity', () {
    test('contains exactly 100 unique questions across all 10 categories', () {
      expect(quizQuestionsData.length, 100);

      final ids = quizQuestionsData.map((q) => q.id).toSet();
      expect(ids.length, 100);

      final expectedCategoryIds =
          heritageCategoriesData.map((c) => c.id).toSet();
      for (final categoryId in expectedCategoryIds) {
        final inCategory = questionsForCategory(categoryId);
        expect(
          inCategory.length,
          10,
          reason: 'Expected 10 questions for $categoryId',
        );
      }
    });

    test('covers both MCQ and True/False plus Easy, Medium, and Hard', () {
      final mcq = questionsForType(QuizQuestionType.multipleChoice);
      final tf = questionsForType(QuizQuestionType.trueFalse);
      expect(mcq.length, 70);
      expect(tf.length, 30);

      expect(questionsForDifficulty(QuizDifficulty.easy).length, 40);
      expect(questionsForDifficulty(QuizDifficulty.medium).length, 40);
      expect(questionsForDifficulty(QuizDifficulty.hard).length, 20);
    });

    test('every question has valid options, bounds, explanation, and topic link',
        () {
      final validTopicIds = heritageTopicsData.map((t) => t.id).toSet();

      for (final q in quizQuestionsData) {
        expect(q.prompt, isNotEmpty);
        expect(q.explanation, isNotEmpty);
        expect(validTopicIds.contains(q.topicId), isTrue,
            reason: 'Unknown topicId ${q.topicId} on ${q.id}');

        if (q.isMultipleChoice) {
          expect(q.options.length, 4, reason: 'MCQ ${q.id} needs 4 options');
          expect(q.options.toSet().length, 4,
              reason: 'MCQ ${q.id} has duplicate options');
        } else {
          expect(q.options, <String>['True', 'False']);
        }

        expect(
          q.correctIndex >= 0 && q.correctIndex < q.options.length,
          isTrue,
          reason: 'Out-of-bounds correctIndex on ${q.id}',
        );
        expect(q.correctAnswer, isNotEmpty);
      }
    });
  });
}
