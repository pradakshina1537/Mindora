import 'package:material_ui/material_ui.dart';

/// Heritage achievement badge chip (completed in Milestone M4).
class BadgeChip extends StatelessWidget {
  const BadgeChip({
    super.key,
    required this.title,
    this.unlocked = false,
  });

  final String title;
  final bool unlocked;

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(
        unlocked ? Icons.verified : Icons.lock_outline,
        size: 18,
      ),
      label: Text(title),
    );
  }
}
