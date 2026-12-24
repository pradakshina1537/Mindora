import 'package:material_ui/material_ui.dart';

/// Interactive answer option button (completed in Milestone M3).
class AnswerOptionTile extends StatelessWidget {
  const AnswerOptionTile({
    super.key,
    required this.label,
    required this.onTap,
    this.isSelected = false,
  });

  final String label;
  final VoidCallback? onTap;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(label),
        selected: isSelected,
        onTap: onTap,
      ),
    );
  }
}
