import 'package:material_ui/material_ui.dart';

import '../models/user_progress.dart';
import '../widgets/badge_chip.dart';

/// Player statistics and badges tab (completed in Milestone M5).
class StatsScreen extends StatelessWidget {
  const StatsScreen({
    super.key,
    required this.progress,
  });

  final UserProgress progress;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        Card(
          child: ListTile(
            leading: const Icon(Icons.bolt_outlined),
            title: const Text('Total XP'),
            trailing: Text('${progress.totalXp}'),
          ),
        ),
        const SizedBox(height: 8),
        Card(
          child: ListTile(
            leading: const Icon(Icons.local_fire_department_outlined),
            title: const Text('Best Streak'),
            trailing: Text('${progress.bestStreak}'),
          ),
        ),
        const SizedBox(height: 16),
        const BadgeChip(title: 'First Journey', unlocked: false),
      ],
    );
  }
}
