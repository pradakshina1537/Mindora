import '../models/heritage_category.dart';
import '../models/heritage_question.dart';

/// Quiz session generator and scoring helper (completed in Milestone M3).
class QuizEngine {
  const QuizEngine(this.questions);

  final List<HeritageQuestion> questions;

  List<HeritageQuestion> buildSession({
    HeritageCategory? category,
    int limit = 10,
  }) {
    final filtered = category == null
        ? List<HeritageQuestion>.from(questions)
        : questions.where((q) => q.category == category).toList();
    return filtered.take(limit).toList();
  }
}
