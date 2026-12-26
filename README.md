# Mindora

> Offline-first Cultural & World Heritage quiz, flashcard study, and progress-tracking application built with Flutter (`mindora` v`1.0.0+1`) for **Android** and **Web**.

---

## 1. Application Name

- **Application Name**: **Mindora**
- **Package Name**: `mindora` (`com.example.mindora`)
- **Version**: `1.0.0+1`
- **Supported Platforms**: Android & Flutter Web
- **Persistence**: Offline-first via `shared_preferences` (`ProgressStorageService`)

---

## 2. Application Features

### Authentication & Multi-Profile Management (`LoginScreen`)
- **Offline Accounts & Guest Play**: Create named learner profiles or start immediately with **Guest Explorer** mode.
- **6 Explorer Avatars**: Choose from *Temple Architect*, *Heritage Scholar*, *World Navigator*, *Culture Artisan*, *Site Explorer*, and *History Chronicler* (`LearnerAvatar`).
- **Optional 4-Digit PIN & Quick Switch**: Protect accounts with an optional 4-digit PIN (`0000`–`9999`) and switch quickly between saved local profiles.

### Heritage Discovery & Flashcard Study (`ExploreScreen`, `TopicDetailScreen`, `FlashcardScreen`)
- **Curated Offline Knowledge Base**:
  - **10 Heritage Categories**: *Ancient Wonders*, *Indian Heritage*, *World Monuments*, *Art & Architecture*, *Cultural Traditions*, *Maritime & Silk Routes*, *Sacred & Pilgrimage Sites*, *Forts & Royal Palaces*, *Archaeological Parks & Ruins*, and *Living Crafts & Oral Epics*.
  - **36 Curated Topics** paired with **72 Structured Learning Facts**, each including real-world examples and historical context.
- **Daily Spotlight & Live Search**: Highlights a deterministic rotating daily topic/fact (`DailySpotlightCard`), live keyword search across titles, facts, eras, and tags, category filter chips, and a saved-topics count pill.
- **Interactive Topic Details**: Bookmark topics, mark topics as studied, expand `FactExampleTile` cards, launch topic-specific flashcards, or start a focused quiz directly from a topic.
- **Spaced-Repetition Flashcards**: Flippable study cards with **Got It** and **Review Again** controls, deck progress bar, automatic studied-topic tracking, and a **+15 Bonus XP** reward on completion.

### Quiz Arena & Mistake Bank (`QuizSetupScreen`, `QuizRunnerScreen`, `QuizResultsScreen`)
- **100 Curated Offline Questions**: Mix of **Multiple Choice** and **True / False** questions across all 10 categories and **Easy** (10 base XP), **Medium** (15 base XP), and **Hard** (25 base XP) difficulty levels.
- **3 Gameplay Modes**:
  - **Practice**: Untimed learning with historical explanations.
  - **Timed Challenge**: Per-question countdown timer (`15s`, `20s`, `30s`, or `45s`) with speed bonus XP.
  - **Mistakes Review**: Dedicated review queue populated automatically from previously missed questions (`mistakeBankIds`).
- **Configurable Sessions**: Filter by category (or *Mixed*), difficulty, and question count (`10`, `20`, or `30`).
- **Live Feedback & Clues**: Real-time question progress bar, answer-streak badge, optional fact-clue toggle, and theme-aware `FeedbackBanner` showing color-coded *Correct / Incorrect / Timed Out* feedback and historical explanations.
- **Detailed Results & Retry**: Final score, accuracy percentage, XP breakdown, duration, comparison against previous best (`ImprovementDelta`), expandable answer review, and **Retry Missed Questions**.

### Gamification, Scoreboard & Progress Analytics (`ScoreboardScreen`, `ProgressScreen`, `SavedSettingsScreen`)
- **XP Rank Progression**: Advance through 6 rank tiers from *Curious Traveler* (`0 XP`) → *Heritage Apprentice* (`50 XP`) → *Monument Scholar* (`150 XP`) → *Archive Curator* (`300 XP`) → *Chronicle Keeper* (`600 XP`) → *Grand Heritage Master* (`1000 XP`).
- **Unlockable Badges & Offline Leaderboard**: Earn prestige badges (`Bronze`, `Silver`, `Gold`, `Legendary`), inspect Top Runs, and sort the offline benchmark scholar leaderboard by XP, Accuracy, Quizzes, Fastest Time, or Recency.
- **Visual Analytics**: `ScoreTrendChart` tracking accuracy across the last 10 attempts, per-category `CategoryMasteryCard` breakdowns (*Novice*, *Exploring*, *Proficient*, *Mastered*), streaks, and overall improvement delta.
- **Saved Library & Preferences**: Review bookmarked topics, launch Mistake Bank or Flashcards, switch Material 3 `ThemeMode` (*System*, *Light*, *Dark*), adjust timed question duration, switch profiles/sign out, or reset progress safely with confirmation.

---

## 3. End Users

- **Students & Competitive Exam Learners**: Individuals studying world history, Indian heritage, art, architecture, and UNESCO landmarks with structured facts, flashcards, and timed quizzes.
- **Travelers & Cultural Enthusiasts**: Curious explorers looking for bite-sized historical context, architectural highlights, and daily heritage spotlights without needing an internet connection.
- **Educators, Families & Shared-Device Study Groups**: Multiple learners sharing an Android phone/tablet or browser who want separate saved profiles, optional 4-digit PINs, personal bookmarks, and local leaderboard competition.
- **Casual Daily Trivia Players**: Users building daily study streaks, chasing higher accuracy deltas, and unlocking scholar ranks and badges offline.

---

## 4. Technical Flow

### Architecture Overview
Mindora uses a layered offline-first Flutter architecture built around `AppState` (`ChangeNotifier`), `QuizEngine`, and `ProgressStorageService` (`SharedPreferences`):

```text
Source-Code/lib/
├── main.dart                     # Initializes WidgetsBinding & boots MindoraApp
├── app/
│   ├── app.dart                  # MindoraApp (HeritageQuizApp): ThemeMode + Auth routing
│   ├── app_state.dart            # Central ChangeNotifier: auth, filters, spotlights, XP, ranks, mastery
│   ├── home_shell.dart           # 5-tab NavigationBar + IndexedStack preserving tab state
│   └── theme.dart                # Material 3 Light & Dark ColorSchemes
├── data/
│   ├── heritage_topics_data.dart # 10 HeritageCategory entries, 36 topics, 72 facts
│   └── quiz_question_data.dart   # 100 MCQ & True/False QuizQuestion entries
├── models/                       # Immutable JSON-serializable data models
├── services/
│   ├── progress_storage_service.dart # Scoped SharedPreferences persistence per user ID
│   └── quiz_engine.dart          # Filtering, scoring, streaks, XP, duration & mistake tracking
├── screens/                      # Login, Explore, TopicDetail, Flashcard, Quiz Setup/Runner/Results, Scoreboard, Progress, SavedSettings
└── widgets/                      # HeritageLogo, DailySpotlightCard, TopicCard, FeedbackBanner, ScoreTrendChart, CategoryMasteryCard, etc.
```

### End-to-End Runtime Flow

```mermaid
flowchart TD
    A["main()"] --> B["MindoraApp.bootstrap()"]
    B --> C["ProgressStorageService.create() loads SharedPreferences"]
    C --> D["AppState.hydrate() restores profiles, activeUserId, theme & progress"]
    D --> E{"Signed-in profile?"}
    E -- "No" --> F["LoginScreen: Create Account / PIN Sign-In / Guest"]
    F --> D
    E -- "Yes" --> G["HomeShell (5-tab NavigationBar + IndexedStack)"]
    G --> H["ExploreScreen: Search, Filter Chips, DailySpotlightCard"]
    H --> I["TopicDetailScreen / FlashcardScreen (+15 Bonus XP)"]
    G --> J["QuizSetupScreen: Mode, Category, Difficulty, Count"]
    J --> K["QuizEngine.filterQuestions() selects & shuffles pool"]
    K --> L["QuizRunnerScreen: Optional Countdown, Clues, FeedbackBanner"]
    L --> M["QuizEngine.evaluateAttempt() & AppState.submitQuizAttempt()"]
    M --> N["Updates XP, Rank Tier, Streaks, Mistake Bank & Badges in SharedPreferences"]
    N --> O["QuizResultsScreen -> Retry Missed / Review Answers"]
    G --> P["ScoreboardScreen / ProgressScreen / SavedSettingsScreen"]
```

1. **Startup & Hydration**: `main.dart` calls `MindoraApp.bootstrap()`, which initializes `ProgressStorageService` over `SharedPreferences`, constructs `AppState`, and calls `hydrate()` to load saved profiles, the active user ID, per-user XP/streaks/bookmarks/mistakes/attempts, scoreboard entries, and `ThemeMode` / timer settings.
2. **Reactive Routing (`app.dart`)**: `MindoraApp` listens to `AppState` and reactively switches between `LoginScreen` (when signed out) and `HomeShell` (when signed in) while applying the active Material 3 `ThemeMode`.
3. **Navigation Shell (`home_shell.dart`)**: `HomeShell` hosts 5 persistent tabs — **Explore**, **Quiz**, **Scores**, **Progress**, and **Saved** — inside an `IndexedStack` so search inputs and scroll state stay intact when switching tabs.
4. **Learning & Flashcard Loop**: Learners browse or filter the 36 curated topics in `ExploreScreen`, inspect `FactExampleTile` entries in `TopicDetailScreen`, bookmark topics, mark topics as studied, or flip through `FlashcardScreen` decks to earn **+15 Bonus XP** via `AppState.awardBonusXp()`.
5. **Quiz Execution & Evaluation Loop**: `QuizSetupScreen` delegates session assembly to `QuizEngine.filterQuestions()` (filtering by category, difficulty, and optional `mistakeBankIds`). During `QuizRunnerScreen`, optional per-question timers track remaining time and `FeedbackBanner` displays instant explanations. On submission, `QuizEngine.evaluateAttempt()` calculates accuracy, base/streak/speed/mode XP bonuses, and updated mistake IDs, while `AppState` unlocks earned `HeritageBadge` awards, records `ScoreboardEntry` history, and persists everything back to `ProgressStorageService`.

---

## Development & Release Commands

```powershell
cd Source-Code
flutter pub get
flutter analyze
flutter test
flutter run -d chrome --web-port=8080
flutter build web --release
flutter build apk --release
```
