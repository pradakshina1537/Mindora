import 'package:material_ui/material_ui.dart';

/// Prestige tiers for heritage achievement badges.
enum BadgeTier {
  bronze,
  silver,
  gold,
  legendary;

  String get label {
    switch (this) {
      case BadgeTier.bronze:
        return 'Bronze';
      case BadgeTier.silver:
        return 'Silver';
      case BadgeTier.gold:
        return 'Gold';
      case BadgeTier.legendary:
        return 'Legendary';
    }
  }

  static BadgeTier fromName(String? raw) {
    final normalized = (raw ?? '').trim().toLowerCase();
    return BadgeTier.values.firstWhere(
      (t) => t.name.toLowerCase() == normalized,
      orElse: () => BadgeTier.bronze,
    );
  }
}

/// Unlockable heritage achievement badge with JSON serialization.
class HeritageBadge {
  const HeritageBadge({
    required this.id,
    required this.title,
    required this.description,
    this.tier = BadgeTier.bronze,
    this.categoryId = 'all',
    this.requiredXp = 0,
    this.isUnlocked = false,
    this.unlockedAt,
    this.iconName = 'award',
  });

  final String id;
  final String title;
  final String description;
  final BadgeTier tier;
  final String categoryId;
  final int requiredXp;
  final bool isUnlocked;
  final DateTime? unlockedAt;
  final String iconName;

  IconData get icon {
    switch (iconName) {
      case 'streak':
        return Icons.local_fire_department_outlined;
      case 'timer':
        return Icons.timer_outlined;
      case 'temple':
        return Icons.temple_hindu_outlined;
      case 'crown':
        return Icons.workspace_premium_outlined;
      case 'award':
      default:
        return Icons.verified_outlined;
    }
  }

  static const List<HeritageBadge> catalog = <HeritageBadge>[
    HeritageBadge(
      id: 'badge_first_journey',
      title: 'First Journey',
      description: 'Complete your very first heritage quiz.',
      tier: BadgeTier.bronze,
      requiredXp: 10,
      iconName: 'award',
    ),
    HeritageBadge(
      id: 'badge_streak_keeper',
      title: 'Streak Keeper',
      description: 'Maintain a 5-question answer streak.',
      tier: BadgeTier.silver,
      requiredXp: 75,
      iconName: 'streak',
    ),
    HeritageBadge(
      id: 'badge_indian_scholar',
      title: 'Indian Heritage Scholar',
      description: 'Master Indian Heritage questions with 80%+ accuracy.',
      tier: BadgeTier.gold,
      categoryId: 'indian_heritage',
      requiredXp: 150,
      iconName: 'temple',
    ),
    HeritageBadge(
      id: 'badge_chronicle_master',
      title: 'Grand Chronicler',
      description: 'Earn 500 total XP across heritage modes.',
      tier: BadgeTier.legendary,
      requiredXp: 500,
      iconName: 'crown',
    ),
  ];

  HeritageBadge copyWith({
    String? id,
    String? title,
    String? description,
    BadgeTier? tier,
    String? categoryId,
    int? requiredXp,
    bool? isUnlocked,
    DateTime? unlockedAt,
    String? iconName,
  }) {
    return HeritageBadge(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      tier: tier ?? this.tier,
      categoryId: categoryId ?? this.categoryId,
      requiredXp: requiredXp ?? this.requiredXp,
      isUnlocked: isUnlocked ?? this.isUnlocked,
      unlockedAt: unlockedAt ?? this.unlockedAt,
      iconName: iconName ?? this.iconName,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'title': title,
        'description': description,
        'tier': tier.name,
        'categoryId': categoryId,
        'requiredXp': requiredXp,
        'isUnlocked': isUnlocked,
        'unlockedAt': unlockedAt?.toIso8601String(),
        'iconName': iconName,
      };

  factory HeritageBadge.fromJson(Map<String, dynamic> json) {
    final rawUnlockedAt = json['unlockedAt']?.toString();
    return HeritageBadge(
      id: (json['id'] ?? '').toString(),
      title: (json['title'] ?? '').toString(),
      description: (json['description'] ?? '').toString(),
      tier: BadgeTier.fromName(json['tier']?.toString()),
      categoryId: (json['categoryId'] ?? 'all').toString(),
      requiredXp: (json['requiredXp'] as num?)?.toInt() ?? 0,
      isUnlocked: json['isUnlocked'] as bool? ?? false,
      unlockedAt:
          rawUnlockedAt != null ? DateTime.tryParse(rawUnlockedAt) : null,
      iconName: (json['iconName'] ?? 'award').toString(),
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HeritageBadge &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
