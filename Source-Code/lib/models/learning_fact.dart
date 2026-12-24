/// Represents an educational heritage learning fact with context and example.
class LearningFact {
  const LearningFact({
    required this.id,
    required this.title,
    required this.region,
    required this.era,
    required this.summary,
    this.tags = const <String>[],
    required this.factText,
    required this.example,
    required this.historicalContext,
    this.topicId = '',
  });

  final String id;
  final String title;
  final String region;
  final String era;
  final String summary;
  final List<String> tags;
  final String factText;
  final String example;
  final String historicalContext;
  final String topicId;

  LearningFact copyWith({
    String? id,
    String? title,
    String? region,
    String? era,
    String? summary,
    List<String>? tags,
    String? factText,
    String? example,
    String? historicalContext,
    String? topicId,
  }) {
    return LearningFact(
      id: id ?? this.id,
      title: title ?? this.title,
      region: region ?? this.region,
      era: era ?? this.era,
      summary: summary ?? this.summary,
      tags: tags ?? this.tags,
      factText: factText ?? this.factText,
      example: example ?? this.example,
      historicalContext: historicalContext ?? this.historicalContext,
      topicId: topicId ?? this.topicId,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'title': title,
        'region': region,
        'era': era,
        'summary': summary,
        'tags': tags,
        'factText': factText,
        'example': example,
        'historicalContext': historicalContext,
        'topicId': topicId,
      };

  factory LearningFact.fromJson(Map<String, dynamic> json) {
    final rawTags = json['tags'];
    return LearningFact(
      id: (json['id'] ?? '').toString(),
      title: (json['title'] ?? '').toString(),
      region: (json['region'] ?? '').toString(),
      era: (json['era'] ?? '').toString(),
      summary: (json['summary'] ?? '').toString(),
      tags: rawTags is List
          ? rawTags.map((e) => e.toString()).toList()
          : const <String>[],
      factText: (json['factText'] ?? json['facttext'] ?? '').toString(),
      example: (json['example'] ?? '').toString(),
      historicalContext: (json['historicalContext'] ??
              json['historicalcontext'] ??
              '')
          .toString(),
      topicId: (json['topicId'] ?? '').toString(),
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LearningFact &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
