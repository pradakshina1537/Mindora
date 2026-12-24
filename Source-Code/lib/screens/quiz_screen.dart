import 'package:material_ui/material_ui.dart';

import '../models/heritage_category.dart';
import '../widgets/heritage_logo.dart';

/// Quiz gameplay screen stub (completed in Milestone M3).
class QuizScreen extends StatelessWidget {
  const QuizScreen({
    super.key,
    required this.category,
  });

  final HeritageCategory category;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: HeritageLogo.header(
          size: 30,
          title: category.label,
          subtitle: 'Quiz Session',
          showSubtitle: true,
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            '${category.label} quiz flow will be implemented in Milestone M3.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
