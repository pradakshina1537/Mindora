import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:mindora/app/theme.dart';
import 'package:mindora/data/heritage_topics_data.dart';
import 'package:mindora/widgets/daily_spotlight_card.dart';
import 'package:mindora/widgets/topic_card.dart';

void main() {
  group('DailySpotlightCard widget', () {
    testWidgets(
        'highlights daily heritage fact with example, historical context, tags, and bookmark',
        (WidgetTester tester) async {
      final topic = heritageTopicsData.first;
      final fact = topic.facts.first;
      bool bookmarked = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: Scaffold(
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: StatefulBuilder(
                builder: (context, setState) {
                  return DailySpotlightCard(
                    fact: fact,
                    topic: topic,
                    isBookmarked: bookmarked,
                    onBookmarkToggle: () =>
                        setState(() => bookmarked = !bookmarked),
                  );
                },
              ),
            ),
          ),
        ),
      );

      expect(find.text('Daily Heritage Fact'), findsOneWidget);
      expect(find.text(fact.title), findsOneWidget);
      expect(find.text(fact.factText), findsOneWidget);
      expect(find.text(fact.example), findsOneWidget);
      expect(find.text(fact.historicalContext), findsOneWidget);
      for (final tag in fact.tags) {
        expect(find.text('#$tag'), findsOneWidget);
      }

      expect(find.byIcon(Icons.bookmark_border), findsOneWidget);
      await tester.tap(find.byKey(Key('spotlight_bookmark_${fact.id}')));
      await tester.pump();
      expect(find.byIcon(Icons.bookmark), findsOneWidget);
    });
  });

  group('TopicCard widget', () {
    testWidgets(
        'displays topic summary, era, region, tags, studied state, and bookmark toggle',
        (WidgetTester tester) async {
      final topic = heritageTopicsData[4]; // Brihadisvara Temple of Thanjavur
      bool bookmarked = false;
      bool studied = false;

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.dark,
          home: Scaffold(
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: StatefulBuilder(
                builder: (context, setState) {
                  return TopicCard(
                    topic: topic,
                    isBookmarked: bookmarked,
                    isStudied: studied,
                    onBookmarkToggle: () =>
                        setState(() => bookmarked = !bookmarked),
                    onMarkStudied: () => setState(() => studied = true),
                  );
                },
              ),
            ),
          ),
        ),
      );

      expect(find.text(topic.title), findsOneWidget);
      expect(find.text(topic.summary), findsOneWidget);
      expect(find.text(topic.era), findsOneWidget);
      expect(find.text(topic.region), findsOneWidget);
      expect(find.text('${topic.facts.length} facts'), findsOneWidget);
      for (final tag in topic.tags) {
        expect(find.text('#$tag'), findsOneWidget);
      }

      await tester.tap(find.byKey(Key('bookmark_topic_${topic.id}')));
      await tester.tap(find.byKey(Key('study_topic_${topic.id}')));
      await tester.pump();

      expect(find.byIcon(Icons.bookmark), findsOneWidget);
      expect(find.byIcon(Icons.check_circle), findsOneWidget);
    });
  });
}
