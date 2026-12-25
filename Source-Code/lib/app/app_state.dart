import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../data/heritage_topics_data.dart';
import '../data/quiz_question_data.dart';
import '../models/heritage_badge.dart';
import '../models/heritage_category.dart';
import '../models/heritage_topic.dart';
import '../models/learner_profile.dart';
import '../models/learning_fact.dart';
import '../models/quiz_attempt.dart';
import '../models/quiz_question.dart';
import '../models/scoreboard_entry.dart';
import '../models/user_progress.dart';
import '../services/progress_storage_service.dart';
import '../services/quiz_engine.dart';

/// Result returned by [AppState] login and registration actions.
class AuthResult {
  const AuthResult._({
    required this.success,
    this.profile,
    this.errorMessage,
  });

  const AuthResult.success(LearnerProfile profile)
      : this._(success: true, profile: profile);

  const AuthResult.failure(String message)
      : this._(success: false, errorMessage: message);

  final bool success;
  final LearnerProfile? profile;
  final String? errorMessage;
}

/// Rank milestone entry used to compute player titles and progress.
class RankTier {
  const RankTier({
    required this.title,
    required this.minXp,
  });

  final String title;
  final int minXp;
}

/// Sorting criteria for the offline benchmark scholar leaderboard.
enum LeaderboardSortMode {
  highestXp,
  highestAccuracy,
  mostQuizzes,
  fastestTime,
  mostRecent,
}

/// Per-category learning and quiz mastery summary.
class CategoryMastery {
  const CategoryMastery({
    required this.category,
    required this.totalTopics,
    required this.studiedTopics,
    required this.totalQuestions,
    required this.attemptsCount,
    required this.bestAccuracyPercent,
    required this.latestAccuracyPercent,
    required this.averageAccuracyPercent,
    required this.masteryPercent,
  });

  final HeritageCategory category;
  final int totalTopics;
  final int studiedTopics;
  final int totalQuestions;
  final int attemptsCount;
  final int bestAccuracyPercent;
  final int latestAccuracyPercent;
  final int averageAccuracyPercent;
  final int masteryPercent;

  String get masteryLabel {
    if (masteryPercent >= 85) return 'Mastered';
    if (masteryPercent >= 60) return 'Proficient';
    if (masteryPercent >= 25) return 'Exploring';
    return 'Novice';
  }
}

/// Score and XP comparison between the latest and previous quiz attempts.
class ImprovementDelta {
  const ImprovementDelta({
    required this.categoryId,
    required this.latestAccuracyPercent,
    required this.previousAccuracyPercent,
    required this.accuracyDeltaPercent,
    required this.latestXp,
    required this.previousXp,
    required this.xpDelta,
  });

  final String categoryId;
  final int latestAccuracyPercent;
  final int? previousAccuracyPercent;
  final int accuracyDeltaPercent;
  final int latestXp;
  final int? previousXp;
  final int xpDelta;

  bool get hasComparison => previousAccuracyPercent != null;
  bool get isImproved =>
      accuracyDeltaPercent > 0 || (accuracyDeltaPercent == 0 && xpDelta > 0);

  String get formattedAccuracyDelta {
    if (!hasComparison) return 'New';
    if (accuracyDeltaPercent > 0) return '+$accuracyDeltaPercent%';
    return '$accuracyDeltaPercent%';
  }

  String get formattedXpDelta {
    if (previousXp == null) return 'New';
    if (xpDelta > 0) return '+$xpDelta XP';
    return '$xpDelta XP';
  }
}

/// Application state extending [ChangeNotifier] for hydration, auth, topic
/// filtering, daily spotlights, quiz submission, rank titles, and badges.
class AppState extends ChangeNotifier {
  AppState({
    required this.storage,
    QuizEngine? quizEngine,
    List<HeritageCategory>? categories,
    List<HeritageTopic>? topics,
    DateTime Function()? clock,
  })  : _quizEngine = quizEngine ?? QuizEngine(),
        _categories = categories ?? heritageCategoriesData,
        _topics = topics ?? heritageTopicsData,
        _clock = clock ?? DateTime.now;

  static const List<RankTier> rankTiers = <RankTier>[
    RankTier(title: 'Curious Traveler', minXp: 0),
    RankTier(title: 'Heritage Apprentice', minXp: 50),
    RankTier(title: 'Monument Scholar', minXp: 150),
    RankTier(title: 'Archive Curator', minXp: 300),
    RankTier(title: 'Chronicle Keeper', minXp: 600),
    RankTier(title: 'Grand Heritage Master', minXp: 1000),
  ];

  final ProgressStorageService storage;
  final QuizEngine _quizEngine;
  final List<HeritageCategory> _categories;
  final List<HeritageTopic> _topics;
  final DateTime Function() _clock;

  bool _isHydrated = false;
  List<LearnerProfile> _profiles = const <LearnerProfile>[];
  String? _activeUserId;
  LearnerProfile? _activeProfile;

  Set<String> _bookmarks = <String>{};
  Set<String> _studiedTopics = <String>{};
  List<QuizAttempt> _quizAttempts = const <QuizAttempt>[];
  Set<String> _mistakeBankIds = <String>{};
  int _totalXp = 0;
  int _currentStreak = 0;
  int _bestStreak = 0;
  Set<String> _unlockedBadgeIds = <String>{};
  List<ScoreboardEntry> _scoreboard = const <ScoreboardEntry>[];

  ThemeMode _themeMode = ThemeMode.system;
  int _timerDurationSeconds =
      ProgressStorageService.defaultTimerDurationSeconds;
  AppSettings _settings = const AppSettings();

  String _selectedCategoryId = 'all';
  String _topicSearchQuery = '';
  bool _bookmarkedOnly = false;

  // ---------------------------------------------------------------------------
  // Read-only state getters
  // ---------------------------------------------------------------------------

  bool get isHydrated => _isHydrated;
  bool get isSignedIn => _activeProfile != null;
  List<LearnerProfile> get profiles => List<LearnerProfile>.unmodifiable(_profiles);
  String? get activeUserId => _activeUserId;
  LearnerProfile? get activeProfile => _activeProfile;

  List<HeritageCategory> get categories => _categories;
  List<HeritageTopic> get allTopics => _topics;

  Set<String> get bookmarks => Set<String>.unmodifiable(_bookmarks);
  Set<String> get studiedTopics => Set<String>.unmodifiable(_studiedTopics);
  List<QuizAttempt> get quizAttempts =>
      List<QuizAttempt>.unmodifiable(_quizAttempts);
  Set<String> get mistakeBankIds => Set<String>.unmodifiable(_mistakeBankIds);
  int get totalXp => _totalXp;
  int get currentStreak => _currentStreak;
  int get bestStreak => _bestStreak;
  Set<String> get unlockedBadgeIds =>
      Set<String>.unmodifiable(_unlockedBadgeIds);
  List<ScoreboardEntry> get scoreboard =>
      List<ScoreboardEntry>.unmodifiable(_scoreboard);

  ThemeMode get themeMode => _themeMode;
  int get timerDurationSeconds => _timerDurationSeconds;
  Duration get timerDuration => Duration(seconds: _timerDurationSeconds);
  AppSettings get settings => _settings;

  String get selectedCategoryId => _selectedCategoryId;
  String get topicSearchQuery => _topicSearchQuery;
  bool get bookmarkedOnly => _bookmarkedOnly;

  // ---------------------------------------------------------------------------
  // Hydration
  // ---------------------------------------------------------------------------

  /// Hydrates profiles, active user state, theme, and timer settings from storage.
  Future<void> hydrate() async {
    _profiles = storage.loadProfiles();
    _activeUserId = storage.loadActiveUserId();
    _activeProfile = storage.loadActiveProfile();
    if (_activeProfile == null) {
      _activeUserId = null;
    }

    _hydrateActiveUserData();

    _scoreboard = storage.loadScoreboard();
    _themeMode = storage.loadThemeMode();
    _timerDurationSeconds = storage.loadTimerDurationSeconds();
    _settings = storage.loadSettings();

    _isHydrated = true;
    notifyListeners();
  }

  void _hydrateActiveUserData() {
    final userId = _activeUserId;
    if (userId == null || userId.isEmpty) {
      _bookmarks = <String>{};
      _studiedTopics = <String>{};
      _quizAttempts = const <QuizAttempt>[];
      _mistakeBankIds = <String>{};
      _totalXp = 0;
      _currentStreak = 0;
      _bestStreak = 0;
      _unlockedBadgeIds = <String>{};
      return;
    }

    _bookmarks = storage.loadBookmarks(userId: userId);
    _studiedTopics = storage.loadStudiedTopics(userId: userId);
    _quizAttempts = storage.loadQuizAttempts(userId: userId);
    _mistakeBankIds = storage.loadMistakes(userId: userId);
    _totalXp = storage.loadXp(userId: userId);
    _currentStreak = storage.loadCurrentStreak(userId: userId);
    _bestStreak = storage.loadBestStreak(userId: userId);
    _unlockedBadgeIds = storage.loadUnlockedBadges(userId: userId);
  }

  // ---------------------------------------------------------------------------
  // Login & Registration
  // ---------------------------------------------------------------------------

  /// Registers a new offline learner profile with optional 4-digit PIN.
  Future<AuthResult> registerProfile({
    required String displayName,
    LearnerAvatar avatar = LearnerAvatar.architect,
    String? pin,
  }) async {
    final trimmedName = displayName.trim();
    if (trimmedName.isEmpty) {
      return const AuthResult.failure('Please enter a display name.');
    }

    final trimmedPin = pin?.trim();
    if (trimmedPin != null &&
        trimmedPin.isNotEmpty &&
        !LearnerProfile.isValidPin(trimmedPin)) {
      return const AuthResult.failure('PIN must be exactly 4 numeric digits.');
    }

    final duplicateExists = _profiles.any(
      (p) => !p.isGuest && p.displayName.toLowerCase() == trimmedName.toLowerCase(),
    );
    if (duplicateExists) {
      return const AuthResult.failure(
        'An explorer with this name already exists.',
      );
    }

    final now = _clock();
    final newProfile = LearnerProfile(
      id: 'learner_${now.microsecondsSinceEpoch}',
      displayName: trimmedName,
      avatar: avatar,
      isGuest: false,
      pin: (trimmedPin == null || trimmedPin.isEmpty) ? null : trimmedPin,
      createdAt: now,
      lastActiveAt: now,
    );

    await storage.upsertProfile(newProfile);
    await storage.saveActiveUserId(newProfile.id);

    _profiles = storage.loadProfiles();
    _activeUserId = newProfile.id;
    _activeProfile = newProfile;
    _hydrateActiveUserData();
    notifyListeners();

    return AuthResult.success(newProfile);
  }

  /// Signs in to an existing learner profile, checking optional 4-digit PIN.
  Future<AuthResult> loginWithProfile({
    required String profileId,
    String? pin,
  }) async {
    final match = _profiles.where((p) => p.id == profileId);
    if (match.isEmpty) {
      return const AuthResult.failure('Profile not found.');
    }

    final target = match.first;
    if (!target.verifyPin(pin ?? '')) {
      return const AuthResult.failure('Incorrect 4-digit PIN.');
    }

    final updated = target.copyWith(lastActiveAt: _clock());
    await storage.upsertProfile(updated);
    await storage.saveActiveUserId(updated.id);

    _profiles = storage.loadProfiles();
    _activeUserId = updated.id;
    _activeProfile = updated;
    _hydrateActiveUserData();
    notifyListeners();

    return AuthResult.success(updated);
  }

  /// Signs in instantaneously using a guest profile without PIN.
  Future<AuthResult> loginAsGuest({
    String displayName = 'Guest Explorer',
    LearnerAvatar avatar = LearnerAvatar.navigator,
  }) async {
    final now = _clock();
    final guest = LearnerProfile.guest(
      id: 'guest',
      displayName: displayName.trim().isEmpty ? 'Guest Explorer' : displayName.trim(),
      avatar: avatar,
      totalXp: storage.loadXp(userId: 'guest'),
      streakCount: storage.loadCurrentStreak(userId: 'guest'),
      createdAt: now,
    ).copyWith(lastActiveAt: now);

    await storage.upsertProfile(guest);
    await storage.saveActiveUserId(guest.id);

    _profiles = storage.loadProfiles();
    _activeUserId = guest.id;
    _activeProfile = guest;
    _hydrateActiveUserData();
    notifyListeners();

    return AuthResult.success(guest);
  }

  /// Signs out the active learner while keeping saved profiles intact.
  Future<void> logout() async {
    await storage.saveActiveUserId(null);
    _activeUserId = null;
    _activeProfile = null;
    _hydrateActiveUserData();
    notifyListeners();
  }

  // ---------------------------------------------------------------------------
  // Topic Filtering, Bookmarks & Study Tracking
  // ---------------------------------------------------------------------------

  void setCategoryFilter(String categoryId) {
    final next = categoryId.trim().isEmpty ? 'all' : categoryId.trim();
    if (_selectedCategoryId == next) return;
    _selectedCategoryId = next;
    notifyListeners();
  }

  void setTopicSearchQuery(String query) {
    if (_topicSearchQuery == query) return;
    _topicSearchQuery = query;
    notifyListeners();
  }

  void setBookmarkedOnly(bool value) {
    if (_bookmarkedOnly == value) return;
    _bookmarkedOnly = value;
    notifyListeners();
  }

  void clearTopicFilters() {
    if (_selectedCategoryId == 'all' &&
        _topicSearchQuery.isEmpty &&
        !_bookmarkedOnly) {
      return;
    }
    _selectedCategoryId = 'all';
    _topicSearchQuery = '';
    _bookmarkedOnly = false;
    notifyListeners();
  }

  /// Filters [_topics] by selected category, search query, and bookmark flag.
  List<HeritageTopic> get filteredTopics {
    final query = _topicSearchQuery.trim().toLowerCase();
    return _topics.where((topic) {
      if (_selectedCategoryId != 'all' &&
          topic.categoryId != _selectedCategoryId) {
        return false;
      }
      if (_bookmarkedOnly && !_bookmarks.contains(topic.id)) {
        return false;
      }
      if (query.isNotEmpty) {
        final inTopic = topic.title.toLowerCase().contains(query) ||
            topic.summary.toLowerCase().contains(query) ||
            topic.region.toLowerCase().contains(query) ||
            topic.era.toLowerCase().contains(query) ||
            topic.tags.any((t) => t.toLowerCase().contains(query));
        final inFacts = topic.facts.any(
          (f) =>
              f.title.toLowerCase().contains(query) ||
              f.factText.toLowerCase().contains(query) ||
              f.era.toLowerCase().contains(query) ||
              f.example.toLowerCase().contains(query) ||
              f.historicalContext.toLowerCase().contains(query) ||
              f.tags.any((t) => t.toLowerCase().contains(query)),
        );
        if (!inTopic && !inFacts) {
          return false;
        }
      }
      return true;
    }).toList(growable: false);
  }

  Future<bool> toggleBookmark(String topicOrItemId) async {
    final userId = _activeUserId;
    final added = await storage.toggleBookmark(topicOrItemId, userId: userId);
    _bookmarks = storage.loadBookmarks(userId: userId);
    notifyListeners();
    return added;
  }

  Future<void> markTopicStudied(String topicId) async {
    final userId = _activeUserId;
    await storage.markTopicStudied(topicId, userId: userId);
    _studiedTopics = storage.loadStudiedTopics(userId: userId);
    notifyListeners();
  }

  // ---------------------------------------------------------------------------
  // Daily Spotlights
  // ---------------------------------------------------------------------------

  int _daySeed(DateTime date) {
    final local = DateTime(date.year, date.month, date.day);
    return local.difference(DateTime(2025, 1, 1)).inDays.abs();
  }

  /// Deterministically selects the daily [HeritageTopic] spotlight for [date].
  HeritageTopic? selectDailyTopicSpotlight([DateTime? date]) {
    if (_topics.isEmpty) return null;
    final idx = _daySeed(date ?? _clock()) % _topics.length;
    return _topics[idx];
  }

  /// Deterministically selects the daily [LearningFact] spotlight for [date].
  LearningFact? selectDailyFactSpotlight([DateTime? date]) {
    final allFacts = _topics.expand((t) => t.facts).toList(growable: false);
    if (allFacts.isEmpty) return null;
    final idx = _daySeed(date ?? _clock()) % allFacts.length;
    return allFacts[idx];
  }

  HeritageTopic? get dailyTopicSpotlight => selectDailyTopicSpotlight();
  LearningFact? get dailyFactSpotlight => selectDailyFactSpotlight();

  // ---------------------------------------------------------------------------
  // Rank Titles & Badges
  // ---------------------------------------------------------------------------

  /// Returns the player's current rank title based on [totalXp].
  String get rankTitle => rankTitleForXp(_totalXp);

  /// Computes rank title for any XP total.
  static String rankTitleForXp(int xp) {
    String current = rankTiers.first.title;
    for (final tier in rankTiers) {
      if (xp >= tier.minXp) {
        current = tier.title;
      }
    }
    return current;
  }

  /// Returns the next rank tier title, or `null` if at max rank.
  String? get nextRankTitle {
    for (final tier in rankTiers) {
      if (_totalXp < tier.minXp) {
        return tier.title;
      }
    }
    return null;
  }

  /// XP remaining to reach the next rank tier (`0` if already at max rank).
  int get xpToNextRank {
    for (final tier in rankTiers) {
      if (_totalXp < tier.minXp) {
        return tier.minXp - _totalXp;
      }
    }
    return 0;
  }

  /// Normalized progress (`0.0` to `1.0`) toward the next rank tier.
  double get rankProgress {
    RankTier current = rankTiers.first;
    RankTier? next;
    for (final tier in rankTiers) {
      if (_totalXp >= tier.minXp) {
        current = tier;
      } else {
        next = tier;
        break;
      }
    }
    if (next == null) return 1.0;
    final span = next.minXp - current.minXp;
    if (span <= 0) return 1.0;
    return ((_totalXp - current.minXp) / span).clamp(0.0, 1.0);
  }

  /// Evaluates badge unlock conditions and returns the full badge list.
  List<HeritageBadge> get badges {
    return HeritageBadge.catalog.map((badge) {
      final unlocked =
          _unlockedBadgeIds.contains(badge.id) || _meetsBadgeCriteria(badge);
      return badge.copyWith(isUnlocked: unlocked);
    }).toList(growable: false);
  }

  List<HeritageBadge> get unlockedBadges =>
      badges.where((b) => b.isUnlocked).toList(growable: false);

  bool _meetsBadgeCriteria(HeritageBadge badge) {
    switch (badge.id) {
      case 'badge_first_journey':
        return _quizAttempts.isNotEmpty || _totalXp >= badge.requiredXp;
      case 'badge_streak_keeper':
        return _bestStreak >= 5 ||
            _currentStreak >= 5 ||
            _totalXp >= badge.requiredXp;
      case 'badge_indian_scholar':
        final hasStrongIndianRun = _quizAttempts.any(
          (a) =>
              a.categoryId == 'indian_heritage' &&
              a.totalQuestions > 0 &&
              a.accuracyPercent >= 80,
        );
        return hasStrongIndianRun || _totalXp >= badge.requiredXp;
      case 'badge_chronicle_master':
        return _totalXp >= badge.requiredXp;
      default:
        return _totalXp >= badge.requiredXp;
    }
  }

  Future<List<HeritageBadge>> _syncUnlockedBadges() async {
    final newlyUnlocked = <HeritageBadge>[];
    final nextIds = Set<String>.from(_unlockedBadgeIds);

    for (final badge in HeritageBadge.catalog) {
      if (!nextIds.contains(badge.id) && _meetsBadgeCriteria(badge)) {
        nextIds.add(badge.id);
        newlyUnlocked.add(
          badge.copyWith(isUnlocked: true, unlockedAt: _clock()),
        );
      }
    }

    if (newlyUnlocked.isNotEmpty) {
      _unlockedBadgeIds = nextIds;
      await storage.saveUnlockedBadges(nextIds, userId: _activeUserId);
    }
    return newlyUnlocked;
  }

  // ---------------------------------------------------------------------------
  // Quiz Sessions & Settings
  // ---------------------------------------------------------------------------

  List<QuizQuestion> buildQuizSession({
    String? categoryId,
    QuizDifficulty? difficulty,
    QuizQuestionType? questionType,
    QuizMode mode = QuizMode.practice,
    int limit = 10,
    bool shuffle = true,
    Random? random,
  }) {
    return _quizEngine.buildSession(
      categoryId: categoryId,
      difficulty: difficulty,
      questionType: questionType,
      mode: mode,
      mistakeBankIds: _mistakeBankIds,
      limit: limit,
      shuffle: shuffle,
      random: random,
    );
  }

  /// Evaluates and persists a completed quiz session, returning evaluation + newly unlocked badges.
  Future<({QuizEvaluation evaluation, List<HeritageBadge> newlyUnlocked})>
      recordQuizAnswers({
    required String attemptId,
    required QuizMode mode,
    required List<QuestionAnswerRecord> answers,
    required DateTime startedAt,
    DateTime? completedAt,
    String categoryId = 'all',
    QuizDifficulty? difficultyFilter,
    QuizQuestionType? questionTypeFilter,
    int? timeLimitSeconds,
  }) async {
    final evaluation = _quizEngine.evaluateAttempt(
      attemptId: attemptId,
      mode: mode,
      answers: answers,
      startedAt: startedAt,
      completedAt: completedAt ?? _clock(),
      categoryId: categoryId,
      difficultyFilter: difficultyFilter,
      questionTypeFilter: questionTypeFilter,
      timeLimitSeconds: timeLimitSeconds ?? _timerDurationSeconds,
      previousStreak: _currentStreak,
      previousMistakeBankIds: _mistakeBankIds,
    );

    await storage.recordQuizEvaluation(
      evaluation,
      learner: _activeProfile,
      userId: _activeUserId,
    );

    _profiles = storage.loadProfiles();
    _activeProfile = storage.loadActiveProfile();
    _scoreboard = storage.loadScoreboard();
    _hydrateActiveUserData();

    final newlyUnlocked = await _syncUnlockedBadges();
    notifyListeners();

    return (evaluation: evaluation, newlyUnlocked: newlyUnlocked);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode == mode) return;
    _themeMode = mode;
    await storage.saveThemeMode(mode);
    _settings = storage.loadSettings();
    notifyListeners();
  }

  Future<void> setTimerDurationSeconds(int seconds) async {
    final clamped = max(5, seconds);
    if (_timerDurationSeconds == clamped) return;
    _timerDurationSeconds = clamped;
    await storage.saveTimerDurationSeconds(clamped);
    _settings = storage.loadSettings();
    notifyListeners();
  }

  /// Awards bonus XP (such as +15 XP on flashcard deck completion), persists it,
  /// updates the active profile, syncs badges, and notifies listeners.
  Future<int> awardBonusXp(int bonusXp) async {
    if (bonusXp <= 0) return _totalXp;
    final nextXp = await storage.addXp(bonusXp, userId: _activeUserId);
    if (_activeProfile != null) {
      final updated = _activeProfile!.copyWith(
        totalXp: nextXp,
        lastActiveAt: _clock(),
      );
      await storage.upsertProfile(updated);
      _profiles = storage.loadProfiles();
      _activeProfile = storage.loadActiveProfile();
    }
    _totalXp = nextXp;
    await _syncUnlockedBadges();
    notifyListeners();
    return nextXp;
  }

  // ---------------------------------------------------------------------------
  // Category Mastery & Improvement Delta Calculations
  // ---------------------------------------------------------------------------

  List<QuizAttempt> _sortedAttemptsForCategory(String categoryId) {
    final normalized = categoryId.trim();
    final filterByCategory = normalized.isNotEmpty && normalized != 'all';
    final matching = _quizAttempts.where((a) {
      if (!filterByCategory) return true;
      return a.categoryId == normalized;
    }).toList(growable: true);

    matching.sort((a, b) {
      final aTime = a.completedAt ?? a.startedAt;
      final bTime = b.completedAt ?? b.startedAt;
      return bTime.compareTo(aTime);
    });
    return matching;
  }

  /// Calculates mastery breakdown for [categoryId] across studied topics and quizzes.
  CategoryMastery masteryForCategory(String categoryId) {
    final category = _categories.firstWhere(
      (c) => c.id == categoryId,
      orElse: () => HeritageCategory.fromId(categoryId),
    );
    final categoryTopics =
        _topics.where((t) => t.categoryId == category.id).toList();
    final studiedCount =
        categoryTopics.where((t) => _studiedTopics.contains(t.id)).length;
    final totalTopics = categoryTopics.length;
    final totalQuestions = _quizEngine.filterQuestions(categoryId: category.id).length;

    final attempts = _sortedAttemptsForCategory(category.id);
    if (attempts.isEmpty) {
      final studiedRatio = totalTopics == 0 ? 0.0 : studiedCount / totalTopics;
      final masteryPercent = (studiedRatio * 40).round().clamp(0, 100);
      return CategoryMastery(
        category: category,
        totalTopics: totalTopics,
        studiedTopics: studiedCount,
        totalQuestions: totalQuestions,
        attemptsCount: 0,
        bestAccuracyPercent: 0,
        latestAccuracyPercent: 0,
        averageAccuracyPercent: 0,
        masteryPercent: masteryPercent,
      );
    }

    int bestAcc = 0;
    int sumAcc = 0;
    for (final attempt in attempts) {
      final acc = attempt.accuracyPercent;
      if (acc > bestAcc) bestAcc = acc;
      sumAcc += acc;
    }

    final latestAcc = attempts.first.accuracyPercent;
    final avgAcc = (sumAcc / attempts.length).round();
    final studiedRatio = totalTopics == 0 ? 0.0 : studiedCount / totalTopics;
    final quizRatio = bestAcc / 100.0;
    final masteryPercent =
        ((studiedRatio * 0.4 + quizRatio * 0.6) * 100).round().clamp(0, 100);

    return CategoryMastery(
      category: category,
      totalTopics: totalTopics,
      studiedTopics: studiedCount,
      totalQuestions: totalQuestions,
      attemptsCount: attempts.length,
      bestAccuracyPercent: bestAcc,
      latestAccuracyPercent: latestAcc,
      averageAccuracyPercent: avgAcc,
      masteryPercent: masteryPercent,
    );
  }

  /// Mastery summary for every heritage category in catalog order.
  List<CategoryMastery> get categoryMasteries => _categories
      .map((category) => masteryForCategory(category.id))
      .toList(growable: false);

  /// Categories sorted by highest mastery percentage first.
  List<CategoryMastery> get topMasteredCategories {
    final sorted = categoryMasteries.toList(growable: true);
    sorted.sort((a, b) {
      final byMastery = b.masteryPercent.compareTo(a.masteryPercent);
      if (byMastery != 0) return byMastery;
      return b.bestAccuracyPercent.compareTo(a.bestAccuracyPercent);
    });
    return List<CategoryMastery>.unmodifiable(sorted);
  }

  /// Computes accuracy and XP deltas between the two most recent attempts.
  ImprovementDelta calculateImprovementDelta({String categoryId = 'all'}) {
    final attempts = _sortedAttemptsForCategory(categoryId);
    if (attempts.isEmpty) {
      return ImprovementDelta(
        categoryId: categoryId,
        latestAccuracyPercent: 0,
        previousAccuracyPercent: null,
        accuracyDeltaPercent: 0,
        latestXp: 0,
        previousXp: null,
        xpDelta: 0,
      );
    }

    final latest = attempts.first;
    if (attempts.length == 1) {
      return ImprovementDelta(
        categoryId: categoryId,
        latestAccuracyPercent: latest.accuracyPercent,
        previousAccuracyPercent: null,
        accuracyDeltaPercent: 0,
        latestXp: latest.xpEarned,
        previousXp: null,
        xpDelta: 0,
      );
    }

    final previous = attempts[1];
    return ImprovementDelta(
      categoryId: categoryId,
      latestAccuracyPercent: latest.accuracyPercent,
      previousAccuracyPercent: previous.accuracyPercent,
      accuracyDeltaPercent: latest.accuracyPercent - previous.accuracyPercent,
      latestXp: latest.xpEarned,
      previousXp: previous.xpEarned,
      xpDelta: latest.xpEarned - previous.xpEarned,
    );
  }

  ImprovementDelta get overallImprovementDelta => calculateImprovementDelta();

  // ---------------------------------------------------------------------------
  // Offline Benchmark Scholar Leaderboard
  // ---------------------------------------------------------------------------

  static final List<ScoreboardEntry> benchmarkScholars =
      List<ScoreboardEntry>.unmodifiable(<ScoreboardEntry>[
    ScoreboardEntry(
      id: 'scholar_meera',
      learnerId: 'benchmark_meera',
      displayName: 'Dr. Meera Iyer',
      avatar: LearnerAvatar.scholar,
      mode: QuizMode.timed,
      categoryId: 'indian_heritage',
      score: 10,
      totalQuestions: 10,
      xpEarned: 220,
      durationSeconds: 68,
      achievedAt: DateTime.utc(2026, 12, 20, 9, 30),
    ),
    ScoreboardEntry(
      id: 'scholar_julian',
      learnerId: 'benchmark_julian',
      displayName: 'Prof. Julian Vance',
      avatar: LearnerAvatar.chronicler,
      mode: QuizMode.timed,
      categoryId: 'ancient_wonders',
      score: 9,
      totalQuestions: 10,
      xpEarned: 185,
      durationSeconds: 74,
      achievedAt: DateTime.utc(2026, 12, 21, 14, 15),
    ),
    ScoreboardEntry(
      id: 'scholar_kenji',
      learnerId: 'benchmark_kenji',
      displayName: 'Kenji Sato',
      avatar: LearnerAvatar.architect,
      mode: QuizMode.practice,
      categoryId: 'world_monuments',
      score: 9,
      totalQuestions: 10,
      xpEarned: 160,
      durationSeconds: 82,
      achievedAt: DateTime.utc(2026, 12, 22, 11, 0),
    ),
    ScoreboardEntry(
      id: 'scholar_amina',
      learnerId: 'benchmark_amina',
      displayName: 'Amina Diallo',
      avatar: LearnerAvatar.navigator,
      mode: QuizMode.timed,
      categoryId: 'maritime_silk_routes',
      score: 8,
      totalQuestions: 10,
      xpEarned: 135,
      durationSeconds: 61,
      achievedAt: DateTime.utc(2026, 12, 23, 16, 40),
    ),
    ScoreboardEntry(
      id: 'scholar_elena',
      learnerId: 'benchmark_elena',
      displayName: 'Elena Rossi',
      avatar: LearnerAvatar.artisan,
      mode: QuizMode.practice,
      categoryId: 'art_architecture',
      score: 7,
      totalQuestions: 10,
      xpEarned: 95,
      durationSeconds: 95,
      achievedAt: DateTime.utc(2026, 12, 19, 10, 5),
    ),
  ]);

  static final Map<String, int> benchmarkScholarQuizCounts = <String, int>{
    'benchmark_meera': 14,
    'benchmark_julian': 11,
    'benchmark_kenji': 9,
    'benchmark_amina': 7,
    'benchmark_elena': 5,
  };

  /// Returns quiz count for a learner on the offline leaderboard.
  int quizzesCountForLearner(String learnerId) {
    final benchmarkCount = benchmarkScholarQuizCounts[learnerId];
    if (benchmarkCount != null) return benchmarkCount;
    if (learnerId == _activeUserId) return _quizAttempts.length;
    return _scoreboard.where((e) => e.learnerId == learnerId).length;
  }

  /// Returns the highest accuracy percentage achieved prior to [excludeAttemptId].
  int? previousBestAccuracyPercent({
    String categoryId = 'all',
    String? excludeAttemptId,
  }) {
    final attempts = _sortedAttemptsForCategory(categoryId)
        .where((a) => a.id != excludeAttemptId)
        .toList(growable: false);
    if (attempts.isEmpty) return null;
    int best = 0;
    for (final attempt in attempts) {
      if (attempt.accuracyPercent > best) {
        best = attempt.accuracyPercent;
      }
    }
    return best;
  }

  /// Returns up to [limit] recent quiz attempts sorted newest-first.
  List<QuizAttempt> recentAttempts({int limit = 10}) {
    final sorted = _sortedAttemptsForCategory('all');
    return sorted.take(limit).toList(growable: false);
  }

  /// Resets learning and quiz progress for the active learner while keeping
  /// their profile and app preferences intact.
  Future<void> resetActiveProgress() async {
    final userId = _activeUserId;
    if (userId == null) return;
    await storage.clearUserProgress(userId);
    if (_activeProfile != null) {
      final resetProfile = _activeProfile!.copyWith(
        totalXp: 0,
        streakCount: 0,
      );
      await storage.upsertProfile(resetProfile);
      _profiles = storage.loadProfiles();
      _activeProfile = storage.loadActiveProfile();
    }
    _hydrateActiveUserData();
    notifyListeners();
  }

  /// Returns a sorted offline leaderboard combining learner runs and benchmark scholars.
  List<ScoreboardEntry> getBenchmarkScholarLeaderboard({
    LeaderboardSortMode sortBy = LeaderboardSortMode.highestXp,
    String categoryId = 'all',
    bool includeBenchmarkScholars = true,
    bool includeLocalRuns = true,
  }) {
    final normalizedCategory = categoryId.trim();
    final filterByCategory =
        normalizedCategory.isNotEmpty && normalizedCategory != 'all';

    final merged = <String, ScoreboardEntry>{};

    if (includeBenchmarkScholars) {
      for (final scholar in benchmarkScholars) {
        if (!filterByCategory || scholar.categoryId == normalizedCategory) {
          merged[scholar.id] = scholar;
        }
      }
    }

    if (includeLocalRuns) {
      for (final entry in _scoreboard) {
        if (!filterByCategory || entry.categoryId == normalizedCategory) {
          merged[entry.id] = entry;
        }
      }
    }

    final list = merged.values.toList(growable: true);
    list.sort((a, b) => _compareScoreboardEntries(a, b, sortBy));
    return List<ScoreboardEntry>.unmodifiable(list);
  }

  /// Returns the 1-based rank of the active learner on the sorted leaderboard, if present.
  int? activeLearnerLeaderboardRank({
    LeaderboardSortMode sortBy = LeaderboardSortMode.highestXp,
    String categoryId = 'all',
  }) {
    final activeId = _activeUserId;
    if (activeId == null) return null;
    final board = getBenchmarkScholarLeaderboard(
      sortBy: sortBy,
      categoryId: categoryId,
    );
    final idx = board.indexWhere((e) => e.learnerId == activeId);
    return idx == -1 ? null : idx + 1;
  }

  int _compareScoreboardEntries(
    ScoreboardEntry a,
    ScoreboardEntry b,
    LeaderboardSortMode sortBy,
  ) {
    switch (sortBy) {
      case LeaderboardSortMode.highestXp:
        final byXp = b.xpEarned.compareTo(a.xpEarned);
        if (byXp != 0) return byXp;
        final byAcc = b.accuracyPercent.compareTo(a.accuracyPercent);
        if (byAcc != 0) return byAcc;
        return a.durationSeconds.compareTo(b.durationSeconds);

      case LeaderboardSortMode.highestAccuracy:
        final byAcc = b.accuracyPercent.compareTo(a.accuracyPercent);
        if (byAcc != 0) return byAcc;
        final byScore = b.score.compareTo(a.score);
        if (byScore != 0) return byScore;
        return b.xpEarned.compareTo(a.xpEarned);

      case LeaderboardSortMode.mostQuizzes:
        final byQuizzes = quizzesCountForLearner(b.learnerId)
            .compareTo(quizzesCountForLearner(a.learnerId));
        if (byQuizzes != 0) return byQuizzes;
        return b.xpEarned.compareTo(a.xpEarned);

      case LeaderboardSortMode.fastestTime:
        final aDuration = a.durationSeconds <= 0 ? 1 << 30 : a.durationSeconds;
        final bDuration = b.durationSeconds <= 0 ? 1 << 30 : b.durationSeconds;
        final byTime = aDuration.compareTo(bDuration);
        if (byTime != 0) return byTime;
        return b.accuracyPercent.compareTo(a.accuracyPercent);

      case LeaderboardSortMode.mostRecent:
        final byDate = b.achievedAt.compareTo(a.achievedAt);
        if (byDate != 0) return byDate;
        return b.xpEarned.compareTo(a.xpEarned);
    }
  }

  /// Exposes total question count helper cleanly when summarizing mastery.
  int totalQuestionCountForCategory(String categoryId) =>
      questionsForCategory(categoryId).length;
}

/// Convenience alias matching store naming.
typedef AppStore = AppState;
