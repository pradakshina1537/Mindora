import 'heritage_category.dart';

/// Difficulty tiers for heritage quiz questions.
enum QuestionDifficulty { easy, medium, hard }

/// Immutable heritage multiple-choice question.
class HeritageQuestion {
  const HeritageQuestion({
    required this.id,
    required this.category,
    required this.prompt,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    required this.region,
    required this.era,
    this.difficulty = QuestionDifficulty.medium,
  });

  final String id;
  final HeritageCategory category;
  final String prompt;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final String region;
  final String era;
  final QuestionDifficulty difficulty;
}
