import 'package:material_ui/material_ui.dart';

import '../app/app_state.dart';
import '../models/heritage_category.dart';
import '../models/heritage_topic.dart';
import '../widgets/fact_example_tile.dart';
import '../widgets/heritage_logo.dart';
import 'flashcard_screen.dart';
import 'quiz_screen.dart';

/// Detailed topic view with [FactExampleTile] cards, bookmark toggle, studied
/// topic marking, a topic flashcards shortcut, and a "Practice This Topic" action.
class TopicDetailScreen extends StatefulWidget {
  const TopicDetailScreen({
    super.key,
    required this.topic,
    required this.appState,
  });

  final HeritageTopic topic;
  final AppState appState;

  @override
  State<TopicDetailScreen> createState() => _TopicDetailScreenState();
}

class _TopicDetailScreenState extends State<TopicDetailScreen> {
  @override
  void initState() {
    super.initState();
    widget.appState.addListener(_onStateChanged);
  }

  @override
  void dispose() {
    widget.appState.removeListener(_onStateChanged);
    super.dispose();
  }

  void _onStateChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  HeritageCategory _resolveCategory() {
    return widget.appState.categories.firstWhere(
      (c) => c.id == widget.topic.categoryId,
      orElse: () => HeritageCategory.fromId(widget.topic.categoryId),
    );
  }

  void _openTopicFlashcards() {
    if (widget.topic.facts.isEmpty) return;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => FlashcardScreen(
          title: widget.topic.title,
          facts: widget.topic.facts,
          appState: widget.appState,
        ),
      ),
    );
  }

  void _practiceThisTopic() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => QuizScreen(
          category: _resolveCategory(),
          appState: widget.appState,
          topicId: widget.topic.id,
          topicTitle: widget.topic.title,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final topic = widget.topic;
    final isBookmarked = widget.appState.bookmarks.contains(topic.id);
    final isStudied = widget.appState.studiedTopics.contains(topic.id);

    return Scaffold(
      appBar: AppBar(
        title: HeritageLogo.header(
          size: 30,
          title: 'Mindora',
          subtitle: _resolveCategory().title,
          showSubtitle: true,
        ),
        actions: <Widget>[
          IconButton(
            key: const Key('topic_detail_bookmark_button'),
            tooltip: isBookmarked ? 'Remove Bookmark' : 'Bookmark Topic',
            icon: Icon(
              isBookmarked ? Icons.bookmark : Icons.bookmark_border,
              color: isBookmarked ? colors.primary : null,
            ),
            onPressed: () => widget.appState.toggleBookmark(topic.id),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: <Widget>[
              Card(
                color: colors.primaryContainer.withValues(alpha: 0.55),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: Text(
                              topic.title,
                              style: theme.textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          if (isStudied)
                            Chip(
                              key: const Key('topic_studied_badge'),
                              avatar: Icon(
                                Icons.check_circle,
                                size: 16,
                                color: colors.primary,
                              ),
                              label: const Text('Studied'),
                            ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${topic.region} • ${topic.era}',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: colors.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        topic.summary,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          height: 1.4,
                        ),
                      ),
                      if (topic.tags.isNotEmpty) ...<Widget>[
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: topic.tags
                              .map(
                                (tag) => Chip(
                                  label: Text('#$tag'),
                                  visualDensity: VisualDensity.compact,
                                ),
                              )
                              .toList(),
                        ),
                      ],
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: <Widget>[
                          FilledButton.icon(
                            key: const Key('topic_detail_practice_button'),
                            onPressed: _practiceThisTopic,
                            icon: const Icon(Icons.quiz_outlined),
                            label: const Text('Practice This Topic'),
                          ),
                          FilledButton.tonalIcon(
                            key: const Key('topic_detail_flashcards_button'),
                            onPressed: topic.facts.isEmpty
                                ? null
                                : _openTopicFlashcards,
                            icon: const Icon(Icons.style_outlined),
                            label: Text(
                              'Topic Flashcards (${topic.facts.length})',
                            ),
                          ),
                          OutlinedButton.icon(
                            key: const Key('topic_detail_studied_button'),
                            onPressed: isStudied
                                ? null
                                : () =>
                                    widget.appState.markTopicStudied(topic.id),
                            icon: Icon(
                              isStudied
                                  ? Icons.check_circle
                                  : Icons.check_circle_outline,
                            ),
                            label: Text(
                              isStudied ? 'Topic Studied' : 'Mark as Studied',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Text(
                'Structured Learning Facts (${topic.facts.length})',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              ...topic.facts.asMap().entries.map(
                    (entry) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: FactExampleTile(
                        fact: entry.value,
                        index: entry.key,
                      ),
                    ),
                  ),
            ],
          ),
        ),
      ),
    );
  }
}
