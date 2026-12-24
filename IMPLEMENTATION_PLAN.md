# Implementation Plan — Mindora (Heritage Quiz Game)

## 1. Goal

- **App Name:** Mindora (`mindora`, org `com.example`, located in `Source-Code/`)
- **Platforms:** Android (Android Studio compatible) and Web
- **Statement:** Mindora is an offline-first cultural and world heritage quiz game for students, travelers, and lifelong learners, featuring curated multiple-choice challenges, instant historical explanations, and local progress persistence via `shared_preferences`.
- **Outcome:** Opening Mindora lands on a Material 3 Heritage Quiz hub where players can launch a Daily Heritage Challenge or pick a category, answer timed or untimed multiple-choice questions with rich explanations, earn XP/streaks/badges saved locally in `shared_preferences`, browse an offline Heritage Sites explorer, and customize light/dark theme and quiz settings.

---

## 2. Screens & Bottom Navigation

### Bottom Navigation (`NavigationBar`, 4 tabs)
1. **Home (`HomeScreen`)** — Displays player XP/streak summary, Daily Heritage Challenge card, and category selector cards.
2. **Explore (`ExploreScreen`)** — Searchable and region-filterable offline catalog of heritage monuments and sites with detail sheets.
3. **Stats (`StatsScreen`)** — Shows total quizzes, accuracy, best category scores, streak history, and unlockable heritage badges.
4. **Settings (`SettingsScreen`)** — Controls Light/Dark/System theme mode, question count, timer toggle, and local progress reset (all persisted in `shared_preferences`).

### Secondary Flow Screens
- **Quiz (`QuizScreen`)** — Interactive question card with category tag, optional countdown timer, 4 answer choices, progress bar, and instant explanation panel.
- **Result (`ResultScreen`)** — End-of-round score, accuracy, XP earned, newly unlocked badges, and expandable answer review.

---

## 3. Data Model & Offline-First Local Persistence

### Core Models
- `HeritageCategory` — Enum/metadata (`ancientWonders`, `indianHeritage`, `worldMonuments`, `artArchitecture`, `culturalTraditions`).
- `HeritageQuestion` — `id`, `category`, `prompt`, `options` (4 strings), `correctIndex`, `explanation`, `region`, `era`, `difficulty`.
- `HeritageSite` — `id`, `name`, `location`, `region`, `era`, `category`, `summary`, `funFact`.
- `UserProgress` — `totalXp`, `quizzesCompleted`, `totalCorrect`, `totalAnswered`, `currentStreak`, `bestStreak`, `lastDailyDate`, `categoryBestScores` (`Map<String, int>`), `unlockedBadgeIds` (`List<String>`), `masteredQuestionIds` (`List<String>`).
- `AppSettings` — `themeMode` (`system`/`light`/`dark`), `questionsPerQuiz` (`5`/`10`/`15`), `timerEnabled` (`bool`), `secondsPerQuestion` (`int`).

### Persistence (`shared_preferences`)
- **100% offline-first:** All questions and heritage site entries are bundled locally in `lib/data/`.
- `StorageService` wraps `SharedPreferences` to read/write JSON-encoded `UserProgress` and `AppSettings` under versioned keys (`mindora_progress_v1`, `mindora_settings_v1`), with graceful fallback to defaults if stored data is empty or corrupted.
- No login, no network dependency, and no server required.

---

## 4. Theme & `lib/` File Structure

### Theme
- **Material 3** (`useMaterial3: true`) with both **Light** and **Dark** `ThemeData`.
- Warm heritage sandstone/terracotta seed palette (`#8D4925`) paired with deep slate/gold accents, rounded cards (`16px` radius), high-contrast answer states (emerald for correct, crimson for incorrect), and responsive max-width centering (`720px`) on Web viewports.

### Planned `Source-Code/lib/` Structure
```text
Source-Code/lib/
├── main.dart
├── app/
│   ├── app.dart
│   ├── navigation.dart
│   └── theme.dart
├── models/
│   ├── heritage_category.dart
│   ├── heritage_question.dart
│   ├── heritage_site.dart
│   └── user_progress.dart
├── data/
│   ├── heritage_questions_data.dart
│   └── heritage_sites_data.dart
├── services/
│   ├── quiz_engine.dart
│   └── storage_service.dart
├── screens/
│   ├── explore_screen.dart
│   ├── home_screen.dart
│   ├── quiz_screen.dart
│   ├── result_screen.dart
│   ├── settings_screen.dart
│   └── stats_screen.dart
└── widgets/
    ├── answer_option_tile.dart
    ├── badge_chip.dart
    └── category_card.dart
```

---

## 5. Milestones & Screenshot Schedule

| Milestone | Scope & Deliverables | Screenshot |
| :--- | :--- | :--- |
| **M1 — Foundation, Theme & Storage** | Material 3 light/dark theme, 4-tab `NavigationBar` shell, core models, `StorageService` (`shared_preferences`), unit tests | `assets/screenshots/01-home-shell.png` |
| **M2 — Heritage Data Bank & Home Hub** | 30+ curated heritage questions + site entries, `HomeScreen` with Daily Challenge banner & category grid, widget tests | `assets/screenshots/02-home-categories.png` |
| **M3 — Quiz Engine & Gameplay Screen** | `QuizEngine`, `QuizScreen` with timer option, answer lock-in states, instant historical explanation sheet, engine/widget tests | `assets/screenshots/03-quiz-gameplay.png` |
| **M4 — Results, XP, Streaks & Badges** | `ResultScreen` with score breakdown, answer review, XP/streak updates, badge unlocking, `shared_preferences` persistence across restarts | `assets/screenshots/04-quiz-results.png` |
| **M5 — Heritage Explore & Stats Dashboard** | `ExploreScreen` (search + region filter + site detail sheet) and `StatsScreen` (category mastery bars + unlocked badges) | `assets/screenshots/05-explore-and-stats.png` |
| **M6 — Settings, Dark Mode & Platform Polish** | `SettingsScreen` (theme switcher, quiz length/timer toggles, reset confirmation), Web/Android responsive polish, full test pass | `assets/screenshots/06-settings-dark-mode.png` |

---

## 6. Verification Plan (Every Milestone)

1. Run `flutter analyze` inside `Source-Code/` -> must report **0 errors**.
2. Run `flutter test` inside `Source-Code/` -> all unit and widget tests must **pass**.
3. Run `flutter run -d chrome --web-port=8080` and capture one real screenshot into `assets/screenshots/NN-short-name.png`.
4. Commit via `commit-progression-changelog-builder` (2 commits per checkpoint: feature commit + `docs(changelog): record progression for <hash>` referencing the screenshot) and push to `origin main` (`https://github.com/pradakshina1537/Mindora.git`).

---

## 7. Risks & Open Questions

- **Python CLI alias on Windows:** `python` currently resolves to the Microsoft Store stub while `py` runs Python `3.14.2`. Changelog scripts will run via `py` unless `python` is configured on `PATH`.
- **Android Studio & device testing:** Opening `Source-Code/` directly in Android Studio gives full Gradle/Flutter IDE support. Since `adb devices` currently reports no attached Android device/emulator, live UI screenshots will be captured on Chrome (`--web-port=8080`), while Android release builds (`apk` and `aab`) will be compiled and verified in Step 5.
- **Open question (defaults chosen):** Mindora defaults to a balanced mix of Indian and World heritage questions (5/10/15 questions per round, configurable in Settings). Confirm if you want any additional heritage categories or specific quiz rules before Step 3.
