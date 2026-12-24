import 'package:flutter_test/flutter_test.dart';

import 'package:mindora/models/heritage_category.dart';
import 'package:mindora/models/heritage_topic.dart';
import 'package:mindora/models/learning_fact.dart';

void main() {
  group('Heritage domain models', () {
    test('HeritageCategory presets and JSON serialization work', () {
      const category = HeritageCategory.indianHeritage;
      expect(category.id, 'indian_heritage');
      expect(category.title, 'Indian Heritage');
      expect(category.region, 'South Asia');
      expect(category.era, isNotEmpty);
      expect(category.summary, isNotEmpty);
      expect(category.tags, contains('unesco'));

      final roundTrip = HeritageCategory.fromJson(category.toJson());
      expect(roundTrip, category);
      expect(roundTrip.title, category.title);
      expect(roundTrip.tags, category.tags);
      expect(roundTrip.icon, category.icon);
    });

    test('LearningFact supports all fields and JSON round-trip', () {
      const fact = LearningFact(
        id: 'fact_chola_01',
        title: 'Interlocking Granite Construction',
        region: 'South Asia',
        era: '11th Century CE',
        summary: 'Dry-masonry granite engineering without mortar.',
        tags: <String>['chola', 'temple', 'engineering'],
        factText:
            'The Brihadisvara Temple tower was built using interlocking granite blocks without mortar.',
        example:
            'Its 66-meter vimana sits atop a massive hollow-core stone structure.',
        historicalContext:
            'Commissioned by Rajaraja Chola I in 1010 CE to showcase imperial Chola craftsmanship.',
        topicId: 'topic_chola_architecture',
      );

      final roundTrip = LearningFact.fromJson(fact.toJson());
      expect(roundTrip, fact);
      expect(roundTrip.title, 'Interlocking Granite Construction');
      expect(roundTrip.region, 'South Asia');
      expect(roundTrip.era, '11th Century CE');
      expect(roundTrip.summary, contains('Dry-masonry'));
      expect(roundTrip.tags, <String>['chola', 'temple', 'engineering']);
      expect(roundTrip.factText, contains('Brihadisvara'));
      expect(roundTrip.example, contains('66-meter'));
      expect(roundTrip.historicalContext, contains('Rajaraja Chola I'));
    });

    test('HeritageTopic nests LearningFacts and serializes cleanly', () {
      const fact = LearningFact(
        id: 'fact_petra_01',
        title: 'Nabataean Water Channels',
        region: 'Middle East',
        era: '4th Century BCE',
        summary: 'Desert hydraulic engineering in Petra.',
        tags: <String>['petra', 'hydraulics'],
        factText:
            'Nabataeans carved terracotta pipelines and cisterns into canyon cliffs.',
        example: 'The Siq gorge channels flash floods away from Al-Khazneh.',
        historicalContext:
            'Controlled frankincense trade routes across the Arabian desert.',
        topicId: 'topic_petra',
      );

      const topic = HeritageTopic(
        id: 'topic_petra',
        title: 'Rock-Cut Petra',
        region: 'Middle East',
        era: '4th Century BCE – 2nd Century CE',
        summary: 'Caravan capital carved into rose-red sandstone.',
        tags: <String>['jordan', 'unesco', 'ancient'],
        categoryId: 'ancient_wonders',
        facts: <LearningFact>[fact],
      );

      final roundTrip = HeritageTopic.fromJson(topic.toJson());
      expect(roundTrip, topic);
      expect(roundTrip.title, 'Rock-Cut Petra');
      expect(roundTrip.facts.length, 1);
      expect(roundTrip.facts.first.factText, contains('terracotta'));
    });
  });
}
