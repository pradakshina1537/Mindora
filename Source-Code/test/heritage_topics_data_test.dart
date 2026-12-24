import 'package:flutter_test/flutter_test.dart';

import 'package:mindora/data/heritage_topics_data.dart';

void main() {
  group('heritage_topics_data catalog integrity', () {
    test('contains exactly 10 heritage categories, 36 topics, and 72 facts',
        () {
      expect(heritageCategoriesData.length, 10);
      expect(heritageTopicsData.length, 36);
      expect(heritageLearningFactsData.length, 72);
    });

    test('has unique IDs and valid category/topic links for every entry', () {
      final categoryIds = heritageCategoriesData.map((c) => c.id).toSet();
      expect(categoryIds.length, 10);

      final topicIds = <String>{};
      final factIds = <String>{};

      for (final topic in heritageTopicsData) {
        expect(topicIds.add(topic.id), isTrue, reason: 'Duplicate topic ${topic.id}');
        expect(
          categoryIds.contains(topic.categoryId),
          isTrue,
          reason: 'Invalid categoryId ${topic.categoryId} on ${topic.id}',
        );
        expect(topic.title, isNotEmpty);
        expect(topic.region, isNotEmpty);
        expect(topic.era, isNotEmpty);
        expect(topic.summary, isNotEmpty);
        expect(topic.tags, isNotEmpty);
        expect(topic.facts.length, 2);

        for (final fact in topic.facts) {
          expect(factIds.add(fact.id), isTrue, reason: 'Duplicate fact ${fact.id}');
          expect(fact.topicId, topic.id);
          expect(fact.title, isNotEmpty);
          expect(fact.region, isNotEmpty);
          expect(fact.era, isNotEmpty);
          expect(fact.summary, isNotEmpty);
          expect(fact.tags, isNotEmpty);
          expect(fact.factText, isNotEmpty);
          expect(fact.example, isNotEmpty);
          expect(fact.historicalContext, isNotEmpty);
        }
      }
    });

    test('query helpers return expected topics and facts', () {
      final indianTopics = topicsForCategory('indian_heritage');
      expect(indianTopics.length, 4);

      final firstTopicFacts = factsForTopic(indianTopics.first.id);
      expect(firstTopicFacts.length, 2);
    });
  });
}
