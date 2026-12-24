import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Display presets for [HeritageLogo].
enum HeritageLogoVariant {
  /// Compact horizontal brand mark tailored for AppBars and page headers.
  header,

  /// Prominent vertical emblem and wordmark tailored for the login screen.
  hero,

  /// Emblem badge only without accompanying text.
  iconOnly,
}

/// Reusable Mindora heritage branding widget for login screens and app headers.
class HeritageLogo extends StatelessWidget {
  const HeritageLogo({
    super.key,
    this.variant = HeritageLogoVariant.header,
    this.size,
    this.title = 'Mindora',
    this.subtitle = 'Heritage Quiz',
    this.showSubtitle = false,
    this.emblemColor,
    this.accentColor,
  });

  /// Compact horizontal logo for [AppBar] titles and section headers.
  const HeritageLogo.header({
    super.key,
    this.size = 36,
    this.title = 'Mindora',
    this.subtitle = 'Heritage Quiz',
    this.showSubtitle = false,
    this.emblemColor,
    this.accentColor,
  }) : variant = HeritageLogoVariant.header;

  /// Prominent vertical logo for login, onboarding, or splash screens.
  const HeritageLogo.hero({
    super.key,
    this.size = 92,
    this.title = 'Mindora',
    this.subtitle = 'World & Cultural Heritage Quiz',
    this.showSubtitle = true,
    this.emblemColor,
    this.accentColor,
  }) : variant = HeritageLogoVariant.hero;

  /// Emblem-only mark for compact badges or avatars.
  const HeritageLogo.icon({
    super.key,
    this.size = 40,
    this.emblemColor,
    this.accentColor,
  })  : variant = HeritageLogoVariant.iconOnly,
        title = 'Mindora',
        subtitle = '',
        showSubtitle = false;

  final HeritageLogoVariant variant;
  final double? size;
  final String title;
  final String subtitle;
  final bool showSubtitle;
  final Color? emblemColor;
  final Color? accentColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final resolvedPrimary = emblemColor ?? colors.primary;
    final resolvedAccent = accentColor ?? colors.tertiary;

    final double emblemSize = size ??
        switch (variant) {
          HeritageLogoVariant.header => 36,
          HeritageLogoVariant.hero => 92,
          HeritageLogoVariant.iconOnly => 40,
        };

    final emblem = _HeritageEmblemBadge(
      size: emblemSize,
      primaryColor: resolvedPrimary,
      accentColor: resolvedAccent,
      isHero: variant == HeritageLogoVariant.hero,
    );

    return Semantics(
      label: '$title Heritage Logo',
      child: switch (variant) {
        HeritageLogoVariant.iconOnly => emblem,
        HeritageLogoVariant.header => Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              emblem,
              const SizedBox(width: 10),
              Flexible(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.3,
                        color: colors.onSurface,
                      ),
                    ),
                    if (showSubtitle && subtitle.isNotEmpty)
                      Text(
                        subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: colors.onSurfaceVariant,
                          letterSpacing: 0.2,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        HeritageLogoVariant.hero => Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              emblem,
              const SizedBox(height: 16),
              Text(
                title,
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.6,
                  color: colors.onSurface,
                ),
              ),
              if (showSubtitle && subtitle.isNotEmpty) ...<Widget>[
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: colors.secondaryContainer.withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    subtitle,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: colors.onSecondaryContainer,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ],
          ),
      },
    );
  }
}

class _HeritageEmblemBadge extends StatelessWidget {
  const _HeritageEmblemBadge({
    required this.size,
    required this.primaryColor,
    required this.accentColor,
    required this.isHero,
  });

  final double size;
  final Color primaryColor;
  final Color accentColor;
  final bool isHero;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final radius = BorderRadius.circular(size * 0.26);

    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(size * 0.14),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            colors.primaryContainer,
            colors.secondaryContainer,
          ],
        ),
        borderRadius: radius,
        border: Border.all(
          color: primaryColor.withValues(alpha: isHero ? 0.45 : 0.3),
          width: isHero ? 1.8 : 1.2,
        ),
        boxShadow: isHero
            ? <BoxShadow>[
                BoxShadow(
                  color: primaryColor.withValues(alpha: 0.18),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ]
            : null,
      ),
      child: CustomPaint(
        painter: _HeritageEmblemPainter(
          primaryColor: primaryColor,
          accentColor: accentColor,
          archVoidColor: colors.surface,
        ),
      ),
    );
  }
}

class _HeritageEmblemPainter extends CustomPainter {
  const _HeritageEmblemPainter({
    required this.primaryColor,
    required this.accentColor,
    required this.archVoidColor,
  });

  final Color primaryColor;
  final Color accentColor;
  final Color archVoidColor;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final primaryPaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.fill;

    final accentPaint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill;

    final archPaint = Paint()
      ..color = archVoidColor
      ..style = PaintingStyle.fill;

    // Stepped heritage plinth base.
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.08, h * 0.84, w * 0.84, h * 0.10),
        Radius.circular(w * 0.03),
      ),
      primaryPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.15, h * 0.74, w * 0.70, h * 0.08),
        Radius.circular(w * 0.03),
      ),
      primaryPaint,
    );

    // Monument facade with central heritage arch.
    final bodyRect = RRect.fromRectAndCorners(
      Rect.fromLTWH(w * 0.21, h * 0.36, w * 0.58, h * 0.38),
      topLeft: Radius.circular(w * 0.05),
      topRight: Radius.circular(w * 0.05),
    );
    canvas.drawRRect(bodyRect, primaryPaint);

    // Inner archway cutout.
    final archPath = Path()
      ..moveTo(w * 0.38, h * 0.74)
      ..lineTo(w * 0.38, h * 0.54)
      ..arcToPoint(
        Offset(w * 0.62, h * 0.54),
        radius: Radius.circular(w * 0.12),
      )
      ..lineTo(w * 0.62, h * 0.74)
      ..close();
    canvas.drawPath(archPath, archPaint);

    // Dome crown above the facade.
    final domePath = Path()
      ..moveTo(w * 0.27, h * 0.36)
      ..quadraticBezierTo(w * 0.50, h * 0.14, w * 0.73, h * 0.36)
      ..close();
    canvas.drawPath(domePath, primaryPaint);

    // Finial & compass star at top apex.
    final starCenter = Offset(w * 0.50, h * 0.14);
    final outerRadius = w * 0.10;
    final innerRadius = w * 0.04;
    final starPath = Path();
    for (int i = 0; i < 8; i++) {
      final angle = (i * math.pi / 4) - math.pi / 2;
      final r = i.isEven ? outerRadius : innerRadius;
      final point = Offset(
        starCenter.dx + math.cos(angle) * r,
        starCenter.dy + math.sin(angle) * r,
      );
      if (i == 0) {
        starPath.moveTo(point.dx, point.dy);
      } else {
        starPath.lineTo(point.dx, point.dy);
      }
    }
    starPath.close();
    canvas.drawPath(starPath, accentPaint);
  }

  @override
  bool shouldRepaint(covariant _HeritageEmblemPainter oldDelegate) {
    return oldDelegate.primaryColor != primaryColor ||
        oldDelegate.accentColor != accentColor ||
        oldDelegate.archVoidColor != archVoidColor;
  }
}
