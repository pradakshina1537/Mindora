import 'learning_fact.dart';

/// Represents a thematic heritage topic containing curated learning facts.
class HeritageTopic {
  const HeritageTopic({
    required this.id,
    required this.title,
    required this.region,
    required this.era,
    required this.summary,
    this.tags = const <String>[],
    this.categoryId = '',
    this.facts = const <LearningFact>[],
  });

  final String id;
  final String title;
  final String region;
  final String era;
  final String summary;
  final List<String> tags;
  final String categoryId;
  final List<LearningFact> facts;

  HeritageTopic copyWith({
    String? id,
    String? title,
    String? region,
    String? era,
    String? summary,
    List<String>? tags,
    String? categoryId,
    List<LearningFact>? facts,
  }) {
    return HeritageTopic(
      id: id ?? this.id,
      title: title ?? this.title,
      region: region ?? this.region,
      era: era ?? this.era,
      summary: summary ?? this.summary,
      tags: tags ?? this.tags,
      categoryId: categoryId ?? this.categoryId,
      facts: facts ?? this.facts,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'title': title,
        'region': region,
        'era': era,
        'summary': summary,
        'tags': tags,
        'categoryId': categoryId,
        'facts': facts.map((f) => f.toJson()).toList(),
      };

  factory HeritageTopic.fromJson(Map<String, dynamic> json) {
    final rawTags = json['tags'];
    final rawFacts = json['facts'];

    return HeritageTopic(
      id: (json['id'] ?? '').toString(),
      title: (json['title'] ?? '').toString(),
      region: (json['region'] ?? '').toString(),
      era: (json['era'] ?? '').toString(),
      summary: (json['summary'] ?? '').toString(),
      tags: rawTags is List
          ? rawTags.map((e) => e.toString()).toList()
          : const <String>[],
      categoryId: (json['categoryId'] ?? '').toString(),
      facts: rawFacts is List
          ? rawFacts
              .whereType<Map<String, dynamic>>()
              .map(LearningFact.fromJson)
              .toList()
          : const <LearningFact>[],
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HeritageTopic &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
