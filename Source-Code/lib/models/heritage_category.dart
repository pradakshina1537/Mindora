import 'package:material_ui/material_ui.dart';

/// Heritage category model with metadata and serialization support.
class HeritageCategory {
  const HeritageCategory({
    required this.id,
    required this.title,
    required this.region,
    required this.era,
    required this.summary,
    this.tags = const <String>[],
    this.icon = Icons.account_balance_outlined,
  });

  final String id;
  final String title;
  final String region;
  final String era;
  final String summary;
  final List<String> tags;
  final IconData icon;

  /// Alias used by category UI widgets.
  String get label => title;

  static const HeritageCategory ancientWonders = HeritageCategory(
    id: 'ancient_wonders',
    title: 'Ancient Wonders',
    region: 'Mediterranean & Middle East',
    era: 'Antiquity (3000 BCE – 500 CE)',
    summary:
        'Iconic feats of ancient engineering, rock-cut cities, and classical monuments.',
    tags: <String>['antiquity', 'architecture', 'wonders'],
    icon: Icons.temple_hindu_outlined,
  );

  static const HeritageCategory indianHeritage = HeritageCategory(
    id: 'indian_heritage',
    title: 'Indian Heritage',
    region: 'South Asia',
    era: 'Indus Valley to Early Modern',
    summary:
        'Temples, stepwells, forts, cave shrines, and living traditions across India.',
    tags: <String>['india', 'temples', 'forts', 'unesco'],
    icon: Icons.account_balance_outlined,
  );

  static const HeritageCategory worldMonuments = HeritageCategory(
    id: 'world_monuments',
    title: 'World Monuments',
    region: 'Global',
    era: 'Ancient to Modern',
    summary:
        'Globally recognized landmarks preserving human ingenuity across continents.',
    tags: <String>['global', 'landmarks', 'unesco'],
    icon: Icons.public_outlined,
  );

  static const HeritageCategory artArchitecture = HeritageCategory(
    id: 'art_architecture',
    title: 'Art & Architecture',
    region: 'Global',
    era: 'Classical to Renaissance & Beyond',
    summary:
        'Sculpture, frescoes, calligraphy, domes, and structural styles through history.',
    tags: <String>['art', 'sculpture', 'design'],
    icon: Icons.palette_outlined,
  );

  static const HeritageCategory culturalTraditions = HeritageCategory(
    id: 'cultural_traditions',
    title: 'Cultural Traditions',
    region: 'Global',
    era: 'Living Heritage',
    summary:
        'Intangible cultural heritage including music, festivals, crafts, and oral epics.',
    tags: <String>['traditions', 'festivals', 'crafts'],
    icon: Icons.celebration_outlined,
  );

  static const List<HeritageCategory> values = <HeritageCategory>[
    ancientWonders,
    indianHeritage,
    worldMonuments,
    artArchitecture,
    culturalTraditions,
  ];

  static HeritageCategory fromId(String id) {
    return values.firstWhere(
      (c) => c.id == id,
      orElse: () => worldMonuments,
    );
  }

  HeritageCategory copyWith({
    String? id,
    String? title,
    String? region,
    String? era,
    String? summary,
    List<String>? tags,
    IconData? icon,
  }) {
    return HeritageCategory(
      id: id ?? this.id,
      title: title ?? this.title,
      region: region ?? this.region,
      era: era ?? this.era,
      summary: summary ?? this.summary,
      tags: tags ?? this.tags,
      icon: icon ?? this.icon,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'title': title,
        'region': region,
        'era': era,
        'summary': summary,
        'tags': tags,
      };

  factory HeritageCategory.fromJson(Map<String, dynamic> json) {
    final id = (json['id'] ?? '').toString();
    final matched = values.where((c) => c.id == id);
    final rawTags = json['tags'];
    return HeritageCategory(
      id: id,
      title: (json['title'] ?? '').toString(),
      region: (json['region'] ?? '').toString(),
      era: (json['era'] ?? '').toString(),
      summary: (json['summary'] ?? '').toString(),
      tags: rawTags is List
          ? rawTags.map((e) => e.toString()).toList()
          : const <String>[],
      icon: matched.isNotEmpty
          ? matched.first.icon
          : Icons.account_balance_outlined,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HeritageCategory &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
