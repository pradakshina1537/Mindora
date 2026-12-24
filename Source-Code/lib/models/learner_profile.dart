import 'package:material_ui/material_ui.dart';

/// Six selectable heritage explorer avatars for [LearnerProfile].
enum LearnerAvatar {
  architect,
  scholar,
  navigator,
  artisan,
  archaeologist,
  chronicler;

  String get id => name;

  String get label {
    switch (this) {
      case LearnerAvatar.architect:
        return 'Temple Architect';
      case LearnerAvatar.scholar:
        return 'Heritage Scholar';
      case LearnerAvatar.navigator:
        return 'World Navigator';
      case LearnerAvatar.artisan:
        return 'Culture Artisan';
      case LearnerAvatar.archaeologist:
        return 'Site Explorer';
      case LearnerAvatar.chronicler:
        return 'History Chronicler';
    }
  }

  IconData get icon {
    switch (this) {
      case LearnerAvatar.architect:
        return Icons.account_balance_outlined;
      case LearnerAvatar.scholar:
        return Icons.menu_book_outlined;
      case LearnerAvatar.navigator:
        return Icons.explore_outlined;
      case LearnerAvatar.artisan:
        return Icons.palette_outlined;
      case LearnerAvatar.archaeologist:
        return Icons.temple_hindu_outlined;
      case LearnerAvatar.chronicler:
        return Icons.history_edu_outlined;
    }
  }

  static List<LearnerAvatar> get options => LearnerAvatar.values;

  static LearnerAvatar fromId(String? raw) {
    final normalized = (raw ?? '').trim().toLowerCase();
    return LearnerAvatar.values.firstWhere(
      (a) => a.name.toLowerCase() == normalized,
      orElse: () => LearnerAvatar.architect,
    );
  }
}

/// Offline learner profile with 6 avatar choices, optional 4-digit PIN, and guest mode.
class LearnerProfile {
  LearnerProfile({
    required this.id,
    required this.displayName,
    this.avatar = LearnerAvatar.architect,
    this.isGuest = false,
    this.pin,
    this.totalXp = 0,
    this.streakCount = 0,
    DateTime? createdAt,
    this.lastActiveAt,
  })  : assert(
          pin == null || pin.isEmpty || isValidPin(pin),
          'Optional PIN must be exactly 4 numeric digits.',
        ),
        createdAt = createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);

  /// Convenience factory for instant guest play without a PIN.
  factory LearnerProfile.guest({
    String id = 'guest',
    String displayName = 'Guest Explorer',
    LearnerAvatar avatar = LearnerAvatar.navigator,
    int totalXp = 0,
    int streakCount = 0,
    DateTime? createdAt,
  }) {
    return LearnerProfile(
      id: id,
      displayName: displayName,
      avatar: avatar,
      isGuest: true,
      pin: null,
      totalXp: totalXp,
      streakCount: streakCount,
      createdAt: createdAt,
    );
  }

  static final RegExp _pinPattern = RegExp(r'^\d{4}$');

  /// Validates that an optional PIN is exactly 4 digits (`0000`–`9999`).
  static bool isValidPin(String? value) {
    if (value == null) return false;
    return _pinPattern.hasMatch(value.trim());
  }

  final String id;
  final String displayName;
  final LearnerAvatar avatar;
  final bool isGuest;
  final String? pin;
  final int totalXp;
  final int streakCount;
  final DateTime createdAt;
  final DateTime? lastActiveAt;

  bool get hasPin => !isGuest && pin != null && isValidPin(pin);

  bool verifyPin(String input) {
    if (!hasPin) return true;
    return pin == input.trim();
  }

  LearnerProfile copyWith({
    String? id,
    String? displayName,
    LearnerAvatar? avatar,
    bool? isGuest,
    String? pin,
    bool clearPin = false,
    int? totalXp,
    int? streakCount,
    DateTime? createdAt,
    DateTime? lastActiveAt,
  }) {
    final nextIsGuest = isGuest ?? this.isGuest;
    final nextPin = (clearPin || nextIsGuest) ? null : (pin ?? this.pin);
    return LearnerProfile(
      id: id ?? this.id,
      displayName: displayName ?? this.displayName,
      avatar: avatar ?? this.avatar,
      isGuest: nextIsGuest,
      pin: nextPin,
      totalXp: totalXp ?? this.totalXp,
      streakCount: streakCount ?? this.streakCount,
      createdAt: createdAt ?? this.createdAt,
      lastActiveAt: lastActiveAt ?? this.lastActiveAt,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'displayName': displayName,
        'avatar': avatar.id,
        'isGuest': isGuest,
        'pin': hasPin ? pin : null,
        'totalXp': totalXp,
        'streakCount': streakCount,
        'createdAt': createdAt.toIso8601String(),
        'lastActiveAt': lastActiveAt?.toIso8601String(),
      };

  factory LearnerProfile.fromJson(Map<String, dynamic> json) {
    final isGuest = json['isGuest'] as bool? ?? false;
    final rawPin = json['pin']?.toString().trim();
    final safePin = (!isGuest && isValidPin(rawPin)) ? rawPin : null;
    final rawLastActive = json['lastActiveAt']?.toString();

    return LearnerProfile(
      id: (json['id'] ?? '').toString(),
      displayName: (json['displayName'] ?? 'Explorer').toString(),
      avatar: LearnerAvatar.fromId(json['avatar']?.toString()),
      isGuest: isGuest,
      pin: safePin,
      totalXp: (json['totalXp'] as num?)?.toInt() ?? 0,
      streakCount: (json['streakCount'] as num?)?.toInt() ?? 0,
      createdAt: DateTime.tryParse((json['createdAt'] ?? '').toString()) ??
          DateTime.fromMillisecondsSinceEpoch(0),
      lastActiveAt:
          rawLastActive != null ? DateTime.tryParse(rawLastActive) : null,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LearnerProfile &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
