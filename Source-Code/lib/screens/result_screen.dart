import 'package:material_ui/material_ui.dart';

import '../widgets/heritage_logo.dart';

/// Quiz result summary stub (completed in Milestone M4).
class ResultScreen extends StatelessWidget {
  const ResultScreen({
    super.key,
    required this.score,
    required this.total,
  });

  final int score;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const HeritageLogo.header(
          size: 30,
          title: 'Mindora',
          subtitle: 'Quiz Results',
          showSubtitle: true,
        ),
      ),
      body: Center(
        child: Text('Score: $score / $total'),
      ),
    );
  }
}
