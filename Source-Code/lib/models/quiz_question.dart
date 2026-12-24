import 'heritage_category.dart';

/// Difficulty levels for quiz questions.
enum QuizDifficulty {
  easy,
  medium,
  hard;

  String get label {
    switch (this) {
      case QuizDifficulty.easy:
        return 'Easy';
      case QuizDifficulty.medium:
        return 'Medium';
      case QuizDifficulty.hard:
        return 'Hard';
    }
  }

  /// Base XP awarded for answering a question of this difficulty correctly.
  int get baseXp {
    switch (this) {
      case QuizDifficulty.easy:
        return 10;
      case QuizDifficulty.medium:
        return 15;
      case QuizDifficulty.hard:
        return 25;
    }
  }

  static QuizDifficulty fromName(String raw) {
    final normalized = raw.trim().toLowerCase();
    return QuizDifficulty.values.firstWhere(
      (d) => d.name.toLowerCase() == normalized,
      orElse: () => QuizDifficulty.medium,
    );
  }
}

/// Supported quiz question formats.
enum QuizQuestionType {
  multipleChoice,
  trueFalse;

  String get label {
    switch (this) {
      case QuizQuestionType.multipleChoice:
        return 'Multiple Choice';
      case QuizQuestionType.trueFalse:
        return 'True / False';
    }
  }

  static QuizQuestionType fromName(String raw) {
    final normalized = raw.trim().toLowerCase().replaceAll('_', '');
    if (normalized == 'truefalse' || normalized == 'trueflase') {
      return QuizQuestionType.trueFalse;
    }
    return QuizQuestionType.multipleChoice;
  }
}

/// Immutable quiz question supporting Easy/Medium/Hard and MCQ/True-False types.
class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.prompt,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    this.type = QuizQuestionType.multipleChoice,
    this.difficulty = QuizDifficulty.medium,
    this.category = HeritageCategory.worldMonuments,
    this.topicId = '',
    this.region = '',
    this.era = '',
    this.tags = const <String>[],
  });

  /// Convenience constructor for Multiple Choice questions.
  const QuizQuestion.multipleChoice({
    required this.id,
    required this.prompt,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    this.difficulty = QuizDifficulty.medium,
    this.category = HeritageCategory.worldMonuments,
    this.topicId = '',
    this.region = '',
    this.era = '',
    this.tags = const <String>[],
  }) : type = QuizQuestionType.multipleChoice;

  /// Convenience constructor for True/False questions.
  const QuizQuestion.trueFalse({
    required this.id,
    required this.prompt,
    required bool answer,
    required this.explanation,
    this.difficulty = QuizDifficulty.easy,
    this.category = HeritageCategory.worldMonuments,
    this.topicId = '',
    this.region = '',
    this.era = '',
    this.tags = const <String>[],
  })  : type = QuizQuestionType.trueFalse,
        options = const <String>['True', 'False'],
        correctIndex = answer ? 0 : 1;

  final String id;
  final String prompt;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final QuizQuestionType type;
  final QuizDifficulty difficulty;
  final HeritageCategory category;
  final String topicId;
  final String region;
  final String era;
  final List<String> tags;

  bool get isMultipleChoice => type == QuizQuestionType.multipleChoice;
  bool get isTrueFalse => type == QuizQuestionType.trueFalse;

  String get correctAnswer =>
      (correctIndex >= 0 && correctIndex < options.length)
          ? options[correctIndex]
          : '';

  bool isCorrectSelection(int? selectedIndex) =>
      selectedIndex != null && selectedIndex == correctIndex;

  QuizQuestion copyWith({
    String? id,
    String? prompt,
    List<String>? options,
    int? correctIndex,
    String? explanation,
    QuizQuestionType? type,
    QuizDifficulty? difficulty,
    HeritageCategory? category,
    String? topicId,
    String? region,
    String? era,
    List<String>? tags,
  }) {
    return QuizQuestion(
      id: id ?? this.id,
      prompt: prompt ?? this.prompt,
      options: options ?? this.options,
      correctIndex: correctIndex ?? this.correctIndex,
      explanation: explanation ?? this.explanation,
      type: type ?? this.type,
      difficulty: difficulty ?? this.difficulty,
      category: category ?? this.category,
      topicId: topicId ?? this.topicId,
      region: region ?? this.region,
      era: era ?? this.era,
      tags: tags ?? this.tags,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'prompt': prompt,
        'options': options,
        'correctIndex': correctIndex,
        'explanation': explanation,
        'type': type.name,
        'difficulty': difficulty.name,
        'categoryId': category.id,
        'topicId': topicId,
        'region': region,
        'era': era,
        'tags': tags,
      };

  factory QuizQuestion.fromJson(Map<String, dynamic> json) {
    final rawOptions = json['options'];
    final rawTags = json['tags'];
    return QuizQuestion(
      id: (json['id'] ?? '').toString(),
      prompt: (json['prompt'] ?? '').toString(),
      options: rawOptions is List
          ? rawOptions.map((e) => e.toString()).toList()
          : const <String>[],
      correctIndex: (json['correctIndex'] as num?)?.toInt() ?? 0,
      explanation: (json['explanation'] ?? '').toString(),
      type: QuizQuestionType.fromName((json['type'] ?? '').toString()),
      difficulty:
          QuizDifficulty.fromName((json['difficulty'] ?? '').toString()),
      category: HeritageCategory.fromId((json['categoryId'] ?? '').toString()),
      topicId: (json['topicId'] ?? '').toString(),
      region: (json['region'] ?? '').toString(),
      era: (json['era'] ?? '').toString(),
      tags: rawTags is List
          ? rawTags.map((e) => e.toString()).toList()
          : const <String>[],
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is QuizQuestion &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
