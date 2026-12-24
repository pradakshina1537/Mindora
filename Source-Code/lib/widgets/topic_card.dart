import 'package:material_ui/material_ui.dart';

import '../models/heritage_topic.dart';

/// Card displaying a [HeritageTopic] summary, era, region, tags, study status,
/// and bookmark toggle button.
class TopicCard extends StatelessWidget {
  const TopicCard({
    super.key,
    required this.topic,
    this.isBookmarked = false,
    this.isStudied = false,
    this.onBookmarkToggle,
    this.onMarkStudied,
    this.onTap,
  });

  final HeritageTopic topic;
  final bool isBookmarked;
  final bool isStudied;
  final VoidCallback? onBookmarkToggle;
  final VoidCallback? onMarkStudied;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      key: Key('topic_card_${topic.id}'),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          topic.title,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: <Widget>[
                            _MetaPill(
                              icon: Icons.schedule_outlined,
                              label: topic.era,
                            ),
                            _MetaPill(
                              icon: Icons.public_outlined,
                              label: topic.region,
                            ),
                            if (topic.facts.isNotEmpty)
                              _MetaPill(
                                icon: Icons.menu_book_outlined,
                                label: '${topic.facts.length} facts',
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  if (onMarkStudied != null)
                    IconButton(
                      key: Key('study_topic_${topic.id}'),
                      tooltip: isStudied ? 'Studied' : 'Mark Studied',
                      icon: Icon(
                        isStudied
                            ? Icons.check_circle
                            : Icons.check_circle_outline,
                        color: isStudied ? colors.primary : null,
                      ),
                      onPressed: onMarkStudied,
                    ),
                  if (onBookmarkToggle != null)
                    IconButton(
                      key: Key('bookmark_topic_${topic.id}'),
                      tooltip: isBookmarked ? 'Remove Bookmark' : 'Save Topic',
                      icon: Icon(
                        isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                        color: isBookmarked ? colors.primary : null,
                      ),
                      onPressed: onBookmarkToggle,
                    ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                topic.summary,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                  height: 1.35,
                ),
              ),
              if (topic.tags.isNotEmpty) ...<Widget>[
                const SizedBox(height: 12),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: topic.tags
                      .map(
                        (tag) => Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: colors.secondaryContainer.withValues(
                              alpha: 0.7,
                            ),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '#$tag',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: colors.onSecondaryContainer,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _MetaPill extends StatelessWidget {
  const _MetaPill({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest.withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(icon, size: 13, color: colors.primary),
          const SizedBox(width: 4),
          Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: colors.onSurfaceVariant,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
