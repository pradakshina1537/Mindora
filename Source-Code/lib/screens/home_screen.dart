import 'package:material_ui/material_ui.dart';

import '../models/heritage_category.dart';
import '../models/user_progress.dart';
import '../widgets/category_card.dart';

/// Home tab placeholder (completed in Milestone M2).
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.progress,
    required this.onSelectCategory,
  });

  final UserProgress progress;
  final ValueChanged<HeritageCategory> onSelectCategory;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final name =
        progress.hasProfile ? progress.playerName : 'Heritage Explorer';

    return ListView(
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        Card(
          color: theme.colorScheme.primaryContainer,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'Welcome, $name',
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: theme.colorScheme.onPrimaryContainer,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'XP: ${progress.totalXp}  •  Streak: ${progress.currentStreak}',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onPrimaryContainer,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Heritage Categories',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        ...HeritageCategory.values.map(
          (category) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: CategoryCard(
              category: category,
              onTap: () => onSelectCategory(category),
            ),
          ),
        ),
      ],
    );
  }
}
