import 'package:material_ui/material_ui.dart';

/// Outcome states rendered by [FeedbackBanner].
enum FeedbackStatus {
  correct,
  incorrect,
  timedOut,
}

/// Color-coded feedback banner displaying correct, incorrect, or timed-out
/// status along with the educational explanation in both light and dark themes.
class FeedbackBanner extends StatelessWidget {
  const FeedbackBanner({
    super.key,
    required this.status,
    required this.explanation,
    this.correctAnswer,
  });

  final FeedbackStatus status;
  final String explanation;
  final String? correctAnswer;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final ({
      Color background,
      Color border,
      Color foreground,
      IconData icon,
      String title,
    }) style = switch (status) {
      FeedbackStatus.correct => (
          background: isDark
              ? const Color(0xFF133A27)
              : const Color(0xFFE6F6EC),
          border: isDark
              ? const Color(0xFF34A86B)
              : const Color(0xFF2E7D32),
          foreground: isDark
              ? const Color(0xFFA7F3C9)
              : const Color(0xFF1B5E20),
          icon: Icons.check_circle_outline,
          title: 'Correct!',
        ),
      FeedbackStatus.incorrect => (
          background: isDark
              ? const Color(0xFF471B1E)
              : const Color(0xFFFDECEC),
          border: isDark
              ? const Color(0xFFE57373)
              : const Color(0xFFC62828),
          foreground: isDark
              ? const Color(0xFFFFCDD2)
              : const Color(0xFF8E1B1B),
          icon: Icons.cancel_outlined,
          title: 'Incorrect',
        ),
      FeedbackStatus.timedOut => (
          background: isDark
              ? const Color(0xFF463010)
              : const Color(0xFFFFF4E5),
          border: isDark
              ? const Color(0xFFFFB74D)
              : const Color(0xFFEF6C00),
          foreground: isDark
              ? const Color(0xFFFFE0B2)
              : const Color(0xFFE65100),
          icon: Icons.timer_off_outlined,
          title: 'Time\'s Up!',
        ),
    };

    return Container(
      key: Key('feedback_banner_${status.name}'),
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: style.background,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: style.border, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Icon(style.icon, color: style.foreground),
              const SizedBox(width: 8),
              Text(
                style.title,
                style: theme.textTheme.titleSmall?.copyWith(
                  color: style.foreground,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          if (status != FeedbackStatus.correct &&
              correctAnswer != null &&
              correctAnswer!.isNotEmpty) ...<Widget>[
            const SizedBox(height: 6),
            Text(
              'Correct answer: $correctAnswer',
              style: theme.textTheme.labelLarge?.copyWith(
                color: style.foreground,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
          const SizedBox(height: 6),
          Text(
            explanation,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: style.foreground,
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }
}
