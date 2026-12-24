import 'package:material_ui/material_ui.dart';

import '../app/app_state.dart';
import '../data/quiz_question_data.dart';
import '../models/heritage_category.dart';
import '../models/quiz_attempt.dart';
import '../widgets/heritage_logo.dart';
import 'quiz_runner_screen.dart';

/// Topic/category quiz wrapper delegating to [QuizRunnerScreen] when [appState]
/// is supplied.
class QuizScreen extends StatelessWidget {
  const QuizScreen({
    super.key,
    required this.category,
    this.appState,
    this.topicId,
    this.topicTitle,
  });

  final HeritageCategory category;
  final AppState? appState;
  final String? topicId;
  final String? topicTitle;

  @override
  Widget build(BuildContext context) {
    final targetLabel = topicTitle ?? category.label;
    final state = appState;
    if (state != null) {
      final topicQuestions = topicId != null
          ? quizQuestionsData.where((q) => q.topicId == topicId).toList()
          : state.buildQuizSession(categoryId: category.id, limit: 10);
      final session = topicQuestions.isNotEmpty
          ? topicQuestions
          : state.buildQuizSession(categoryId: category.id, limit: 10);

      return QuizRunnerScreen(
        appState: state,
        title: targetLabel,
        subtitle: topicId != null ? 'Topic Practice' : 'Quiz Session',
        categoryId: category.id,
        mode: QuizMode.practice,
        questions: session,
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: HeritageLogo.header(
          size: 30,
          title: targetLabel,
          subtitle: topicId != null ? 'Topic Practice' : 'Quiz Session',
          showSubtitle: true,
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            '$targetLabel quiz flow ready.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
