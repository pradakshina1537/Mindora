import 'package:material_ui/material_ui.dart';

import 'quiz_question.dart';

/// Quiz gameplay modes supported in Mindora.
enum QuizMode {
  practice,
  timed,
  mistakesReview;

  String get label {
    switch (this) {
      case QuizMode.practice:
        return 'Practice';
      case QuizMode.timed:
        return 'Timed Challenge';
      case QuizMode.mistakesReview:
        return 'Mistakes Review';
    }
  }

  String get description {
    switch (this) {
      case QuizMode.practice:
        return 'Learn at your own pace with instant historical explanations.';
      case QuizMode.timed:
        return 'Answer before the countdown ends to earn bonus XP.';
      case QuizMode.mistakesReview:
        return 'Revisit and master questions you previously missed.';
    }
  }

  IconData get icon {
    switch (this) {
      case QuizMode.practice:
        return Icons.school_outlined;
      case QuizMode.timed:
        return Icons.timer_outlined;
      case QuizMode.mistakesReview:
        return Icons.replay_circle_filled_outlined;
    }
  }

  bool get isTimed => this == QuizMode.timed;
  bool get isPractice => this == QuizMode.practice;
  bool get isMistakesReview => this == QuizMode.mistakesReview;

  static QuizMode fromName(String raw) {
    final normalized = raw.trim().toLowerCase().replaceAll('_', '');
    if (normalized == 'timed') {
      return QuizMode.timed;
    }
    if (normalized == 'mistakesreview') {
      return QuizMode.mistakesReview;
    }
    return QuizMode.practice;
  }
}

/// Individual answered question entry inside a [QuizAttempt].
class QuestionAnswerRecord {
  const QuestionAnswerRecord({
    required this.questionId,
    required this.selectedIndex,
    required this.correctIndex,
    required this.isCorrect,
    this.difficulty = QuizDifficulty.medium,
    this.questionType = QuizQuestionType.multipleChoice,
    this.timeSpentSeconds = 0,
  });

  final String questionId;
  final int? selectedIndex;
  final int correctIndex;
  final bool isCorrect;
  final QuizDifficulty difficulty;
  final QuizQuestionType questionType;
  final int timeSpentSeconds;

  bool get wasSkipped => selectedIndex == null;

  Map<String, dynamic> toJson() => <String, dynamic>{
        'questionId': questionId,
        'selectedIndex': selectedIndex,
        'correctIndex': correctIndex,
        'isCorrect': isCorrect,
        'difficulty': difficulty.name,
        'questionType': questionType.name,
        'timeSpentSeconds': timeSpentSeconds,
      };

  factory QuestionAnswerRecord.fromJson(Map<String, dynamic> json) {
    return QuestionAnswerRecord(
      questionId: (json['questionId'] ?? '').toString(),
      selectedIndex: (json['selectedIndex'] as num?)?.toInt(),
      correctIndex: (json['correctIndex'] as num?)?.toInt() ?? 0,
      isCorrect: json['isCorrect'] as bool? ?? false,
      difficulty:
          QuizDifficulty.fromName((json['difficulty'] ?? '').toString()),
      questionType:
          QuizQuestionType.fromName((json['questionType'] ?? '').toString()),
      timeSpentSeconds: (json['timeSpentSeconds'] as num?)?.toInt() ?? 0,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is QuestionAnswerRecord &&
          runtimeType == other.runtimeType &&
          questionId == other.questionId &&
          selectedIndex == other.selectedIndex &&
          correctIndex == other.correctIndex &&
          isCorrect == other.isCorrect &&
          difficulty == other.difficulty &&
          questionType == other.questionType &&
          timeSpentSeconds == other.timeSpentSeconds;

  @override
  int get hashCode => Object.hash(
        questionId,
        selectedIndex,
        correctIndex,
        isCorrect,
        difficulty,
        questionType,
        timeSpentSeconds,
      );
}

/// Complete record of a single quiz session across Practice, Timed, or Mistakes Review.
class QuizAttempt {
  const QuizAttempt({
    required this.id,
    required this.mode,
    required this.startedAt,
    this.categoryId = 'all',
    this.difficultyFilter,
    this.questionTypeFilter,
    this.completedAt,
    this.timeLimitSeconds,
    this.answers = const <QuestionAnswerRecord>[],
    this.xpEarned = 0,
  });

  final String id;
  final QuizMode mode;
  final String categoryId;
  final QuizDifficulty? difficultyFilter;
  final QuizQuestionType? questionTypeFilter;
  final DateTime startedAt;
  final DateTime? completedAt;
  final int? timeLimitSeconds;
  final List<QuestionAnswerRecord> answers;
  final int xpEarned;

  int get totalQuestions => answers.length;
  int get correctCount => answers.where((a) => a.isCorrect).length;
  int get wrongCount => answers.where((a) => !a.isCorrect).length;

  List<String> get missedQuestionIds =>
      answers.where((a) => !a.isCorrect).map((a) => a.questionId).toList();

  double get accuracy =>
      totalQuestions == 0 ? 0.0 : correctCount / totalQuestions;

  int get accuracyPercent => (accuracy * 100).round();

  bool get isCompleted => completedAt != null;

  Duration get duration =>
      (completedAt ?? DateTime.now()).difference(startedAt);

  QuizAttempt copyWith({
    String? id,
    QuizMode? mode,
    String? categoryId,
    QuizDifficulty? difficultyFilter,
    QuizQuestionType? questionTypeFilter,
    DateTime? startedAt,
    DateTime? completedAt,
    int? timeLimitSeconds,
    List<QuestionAnswerRecord>? answers,
    int? xpEarned,
  }) {
    return QuizAttempt(
      id: id ?? this.id,
      mode: mode ?? this.mode,
      categoryId: categoryId ?? this.categoryId,
      difficultyFilter: difficultyFilter ?? this.difficultyFilter,
      questionTypeFilter: questionTypeFilter ?? this.questionTypeFilter,
      startedAt: startedAt ?? this.startedAt,
      completedAt: completedAt ?? this.completedAt,
      timeLimitSeconds: timeLimitSeconds ?? this.timeLimitSeconds,
      answers: answers ?? this.answers,
      xpEarned: xpEarned ?? this.xpEarned,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'mode': mode.name,
        'categoryId': categoryId,
        'difficultyFilter': difficultyFilter?.name,
        'questionTypeFilter': questionTypeFilter?.name,
        'startedAt': startedAt.toIso8601String(),
        'completedAt': completedAt?.toIso8601String(),
        'timeLimitSeconds': timeLimitSeconds,
        'answers': answers.map((a) => a.toJson()).toList(),
        'xpEarned': xpEarned,
      };

  factory QuizAttempt.fromJson(Map<String, dynamic> json) {
    final rawDiff = json['difficultyFilter']?.toString();
    final rawType = json['questionTypeFilter']?.toString();
    final rawCompleted = json['completedAt']?.toString();
    final rawAnswers = json['answers'];

    return QuizAttempt(
      id: (json['id'] ?? '').toString(),
      mode: QuizMode.fromName((json['mode'] ?? '').toString()),
      categoryId: (json['categoryId'] ?? 'all').toString(),
      difficultyFilter: rawDiff != null && rawDiff.isNotEmpty
          ? QuizDifficulty.fromName(rawDiff)
          : null,
      questionTypeFilter: rawType != null && rawType.isNotEmpty
          ? QuizQuestionType.fromName(rawType)
          : null,
      startedAt: DateTime.tryParse((json['startedAt'] ?? '').toString()) ??
          DateTime.fromMillisecondsSinceEpoch(0),
      completedAt:
          rawCompleted != null ? DateTime.tryParse(rawCompleted) : null,
      timeLimitSeconds: (json['timeLimitSeconds'] as num?)?.toInt(),
      answers: rawAnswers is List
          ? rawAnswers
              .whereType<Map<String, dynamic>>()
              .map(QuestionAnswerRecord.fromJson)
              .toList()
          : const <QuestionAnswerRecord>[],
      xpEarned: (json['xpEarned'] as num?)?.toInt() ?? 0,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is QuizAttempt &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
