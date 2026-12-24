import 'heritage_category.dart';

/// Offline heritage encyclopedia entry displayed in Explore.
class HeritageSite {
  const HeritageSite({
    required this.id,
    required this.name,
    required this.location,
    required this.region,
    required this.era,
    required this.category,
    required this.summary,
    required this.funFact,
  });

  final String id;
  final String name;
  final String location;
  final String region;
  final String era;
  final HeritageCategory category;
  final String summary;
  final String funFact;
}
