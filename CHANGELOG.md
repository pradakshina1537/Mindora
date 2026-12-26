# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [ea7c1a9] - 2026-12-26 11:57:59 IST

- **Progression**: `c0256b1` --> `9b4143c` --> `ea7c1a9`
- **Old Commit Hash**: `c0256b1` (changelog commit: `9b4143c`)
- **New Commit Hash**: `ea7c1a9`
- **Timestamp (IST)**: `2026-12-26 11:57:59 IST`
- **Commit Message**: `twenty-first commit`

### Progression Summary
Replaced the default Flutter launcher icons across Android (legacy mipmaps and adaptive icon XMLs/foregrounds) and Web (favicon and PWA icons) with Mindora's custom heritage monument and compass-star emblem, and updated AndroidManifest.xml and web/manifest.json branding to Mindora.

### Keylogger Report
The user requested replacing the default Flutter mobile app logo with a meaningful custom Mindora logo, rebuilding the final release APK, and committing all changes. This commit packages the custom Android and Web launcher icons and manifest updates that produce the updated final APK.

---

## [c0256b1] - 2026-12-26 11:11:53 IST

- **Progression**: `7522ae3` --> `8a5758e` --> `c0256b1`
- **Old Commit Hash**: `7522ae3` (changelog commit: `8a5758e`)
- **New Commit Hash**: `c0256b1`
- **Timestamp (IST)**: `2026-12-26 11:11:53 IST`
- **Commit Message**: `twentieth commit`

### Progression Summary
Replaced the placeholder root README.md with full Mindora documentation covering Application Name, Application Features, End Users, and Technical Flow including project structure, Mermaid runtime diagram, and build commands.

### Keylogger Report
The latest keylogger log (2026-12-24__15-02-45.log) precedes this documentation request, where the user asked for a README documenting the Application Name, Application Features, End Users, and Technical Flow. The committed README.md fulfills that documentation request directly.

---

## [7522ae3] - 2026-12-26 10:19:43 IST

- **Progression**: `2434079` --> `68cccf3` --> `7522ae3`
- **Old Commit Hash**: `2434079` (changelog commit: `68cccf3`)
- **New Commit Hash**: `7522ae3`
- **Timestamp (IST)**: `2026-12-26 10:19:43 IST`
- **Commit Message**: `nineteenth commit`

### Progression Summary
Disabled Kotlin incremental compilation in Source-Code/android/gradle.properties by setting kotlin.incremental=false to prevent Windows incremental cache lock errors during release builds. Verified release Android APK and AAB artifact generation alongside the live Mindora Web build.

### Keylogger Report
The latest keylogger log (2026-12-24__15-02-45.log) reflects the user's feature completion prompts and request to verify app completion, the localhost web URL, and the release APK file. This commit records the Android Gradle build configuration fix needed to deliver those final release artifacts.

---

## [2434079] - 2026-12-25 19:57:42 IST

- **Progression**: `8ac66b4` --> `c0c1c30` --> `2434079`
- **Old Commit Hash**: `8ac66b4` (changelog commit: `c0c1c30`)
- **New Commit Hash**: `2434079`
- **Timestamp (IST)**: `2026-12-25 19:57:42 IST`
- **Commit Message**: `eighteenth commit`

### Progression Summary
Built QuizResultsScreen, ScoreboardScreen, ScoreTrendChart, CategoryMasteryCard, ProgressScreen, and SavedSettingsScreen.
Wired HomeShell to all 5 screens and exposed HeritageQuizApp in app.dart with ThemeMode and profile switching.
Added widget tests across all 17 test suites with flutter analyze (0 issues) and 61/61 passing tests.

### Keylogger Report
Latest log setup/keylogger/Windows/logs/2026-12-24__15-02-45.log covers the active session in Visual Studio Code.
The subsequent prompt requested QuizResultsScreen, ScoreboardScreen, ProgressScreen, SavedSettingsScreen, charts, and tests.
All implemented screens, widgets, 61 passing tests, and zero analyzer issues align with commit eighteenth commit.

---

## [8ac66b4] - 2026-12-24 15:23:51 IST

- **Progression**: `b6eb854` --> `1023818` --> `8ac66b4`
- **Old Commit Hash**: `b6eb854` (changelog commit: `1023818`)
- **New Commit Hash**: `8ac66b4`
- **Timestamp (IST)**: `2026-12-24 15:23:51 IST`
- **Commit Message**: `seventeenth commit`

### Progression Summary
Built QuizSetupScreen to pick category or Mixed, Practice/Timed/Mistakes Review mode, difficulty, and 10/20/30 questions.
Built FeedbackBanner widget with light/dark theme color coding for correct, incorrect, and timed-out states plus explanations.
Built QuizRunnerScreen with progress, live streak badge, optional countdown timer, fact clues toggle, and immediate FeedbackBanner (57/57 tests).

### Keylogger Report
Latest log setup/keylogger/Windows/logs/2026-12-24__15-02-45.log (1236 bytes) records typing this multi-part prompt in PROMPT.md.
It captures requesting QuizSetupScreen (10/20/30 counts), FeedbackBanner (light/dark themes), and QuizRunnerScreen (streak, timer, clues).
These recorded instructions align directly with the committed quiz flow screens, widgets, tests, and commit 8ac66b4.

---

## [b6eb854] - 2026-12-24 15:11:42 IST

- **Progression**: `c80f3e3` --> `1134012` --> `b6eb854`
- **Old Commit Hash**: `c80f3e3` (changelog commit: `1134012`)
- **New Commit Hash**: `b6eb854`
- **Timestamp (IST)**: `2026-12-24 15:11:42 IST`
- **Commit Message**: `sixteenth commit`

### Progression Summary
Built FactExampleTile and TopicDetailScreen with bookmark toggle, studied marking, topic flashcards shortcut, and Practice This Topic.
Built FlashcardScreen with flippable study cards, Got It and Review Again spaced repetition controls, progress indicator, and +15 Bonus XP.
Wired both screens into ExploreScreen and HomeShell with flutter analyze (0 issues) and 53/53 passing tests.

### Keylogger Report
Latest log setup/keylogger/Windows/logs/2026-12-24__15-02-45.log (560 bytes) captures typing this prompt at 2026-12-24T15:02:49 in PROMPT.md.
It records requesting TopicDetailScreen with FactExampleTile cards, bookmark/studied controls, flashcards shortcut, and Practice This Topic.
It also captures requesting FlashcardScreen with flippable cards, Got It/Review Again spaced repetition, progress indicator, and +15 bonus XP.

---

## [c80f3e3] - 2026-12-24 15:00:29 IST

- **Progression**: `d201b56` --> `c9fa461` --> `c80f3e3`
- **Old Commit Hash**: `d201b56` (changelog commit: `c9fa461`)
- **New Commit Hash**: `c80f3e3`
- **Timestamp (IST)**: `2026-12-24 15:00:29 IST`
- **Commit Message**: `fifteenth commit`

### Progression Summary
Built ExploreScreen featuring live search across topics, facts, eras, examples, and tags plus category filter chips.
Added DailySpotlightCard, a live Saved count pill, topic detail bottom sheet, and interactive FlashcardsDeckScreen launcher.
Wired ExploreScreen into HomeShell and verified with flutter analyze (0 issues) and 51/51 passing tests.

### Keylogger Report
Latest log setup/keylogger/Windows/logs/2026-12-24__14-34-00.log (983 bytes) captures typing this prompt in PROMPT.md - Visual Studio Code.
It records requesting ExploreScreen with live search across topics/facts/eras, category filter chips, DailySpotlightCard, saved count pill, and flashcards deck launcher.
These recorded instructions align directly with explore_screen.dart, home_shell.dart, explore_screen_test.dart, and commit c80f3e3.

---

## [d201b56] - 2026-12-24 14:51:23 IST

- **Progression**: `b3d2d76` --> `0a847ed` --> `d201b56`
- **Old Commit Hash**: `b3d2d76` (changelog commit: `0a847ed`)
- **New Commit Hash**: `d201b56`
- **Timestamp (IST)**: `2026-12-24 14:51:23 IST`
- **Commit Message**: `fourteenth commit`

### Progression Summary
Built DailySpotlightCard widget highlighting a daily heritage LearningFact with example, historical context, tags, and bookmark toggle.
Built TopicCard widget displaying topic summaries, eras, regions, fact counts, tag pills, studied state, and bookmark action.
Wired both widgets into HomeShell Explore/Saved tabs with flutter analyze (0 issues) and 48/48 passing tests.

### Keylogger Report
Latest log setup/keylogger/Windows/logs/2026-12-24__14-34-00.log (912 bytes) captures typing this prompt in PROMPT.md - Visual Studio Code.
It records requesting DailySpotlightCard and TopicCard widgets to highlight a daily heritage fact and display topic summaries, eras, tags, and bookmarks.
These recorded instructions align directly with daily_spotlight_card.dart, topic_card.dart, home_shell.dart, and commit d201b56.

---

## [b3d2d76] - 2026-12-24 14:40:49 IST

- **Progression**: `7bd9bb6` --> `7708716` --> `b3d2d76`
- **Old Commit Hash**: `7bd9bb6` (changelog commit: `7708716`)
- **New Commit Hash**: `b3d2d76`
- **Timestamp (IST)**: `2026-12-24 14:40:49 IST`
- **Commit Message**: `thirteenth commit`

### Progression Summary
Built HomeShell featuring a 5-destination NavigationBar (Explore, Quiz, Scores, Progress, Saved) backed by IndexedStack.
Preserved tab widget state across tab switches and wired MindoraApp directly to HomeShell.
Added home_shell_test.dart and verified with flutter analyze (0 issues) and 46/46 passing tests.

### Keylogger Report
Latest log setup/keylogger/Windows/logs/2026-12-24__14-34-00.log (584 bytes) captures this prompt at 2026-12-24T14:37:03 in PROMPT.md - Visual Studio Code.
It records requesting HomeShell with a 5-destination NavigationBar (Explore, Quiz, Scores, Progress, Saved) preserving tab state with IndexedStack.
These recorded instructions align directly with home_shell.dart, home_shell_test.dart, and commit b3d2d76.

---

## [7bd9bb6] - 2026-12-24 14:36:55 IST

- **Progression**: `af992a5` --> `1eea277` --> `7bd9bb6`
- **Old Commit Hash**: `af992a5` (changelog commit: `1eea277`)
- **New Commit Hash**: `7bd9bb6`
- **Timestamp (IST)**: `2026-12-24 14:36:55 IST`
- **Commit Message**: `twelfth commit`

### Progression Summary
Built LoginScreen featuring HeritageLogo.hero, a Create Account / Sign In toggle, and a 6-avatar picker.
Added optional 4-digit PIN validation during account creation and PIN unlock verification on sign-in.
Added quick-switch cards for saved profiles, wired MindoraApp to AppState, and verified 43/43 passing tests.

### Keylogger Report
Latest log setup/keylogger/Windows/logs/2026-12-24__14-34-00.log (333 bytes) reflects post-rotation Windows unlock and Chrome browser activity.
The LoginScreen prompt was submitted earlier in Visual Studio Code before the 14:34 log file started.
Committed implementation changes match the requested LoginScreen features and commit 7bd9bb6.

---

## [af992a5] - 2026-12-24 13:18:28 IST

- **Progression**: `51a8691` --> `547e249` --> `af992a5`
- **Old Commit Hash**: `51a8691` (changelog commit: `547e249`)
- **New Commit Hash**: `af992a5`
- **Timestamp (IST)**: `2026-12-24 13:18:28 IST`
- **Commit Message**: `eleventh commit`

### Progression Summary
Added CategoryMastery calculations to AppState (AppStore) combining studied topics and best quiz accuracy across all 10 categories.
Added ImprovementDelta calculations comparing latest vs previous accuracy and XP attempts.
Added offline benchmark scholar leaderboard sorting across XP, accuracy, time, and recency with 40/40 passing tests.

### Keylogger Report
Latest log setup/keylogger/Windows/logs/2026-12-24__13-00-00.log (469 bytes) captures this prompt in PROMPT.md.
It records requesting category mastery, improvement-delta calculations, and offline benchmark scholar leaderboard sorting.
These recorded instructions align directly with the updates in app_state.dart, app_state_test.dart, and commit af992a5.

---

## [51a8691] - 2026-12-24 13:09:31 IST

- **Progression**: `9f08ff3` --> `fe574eb` --> `51a8691`
- **Old Commit Hash**: `9f08ff3` (changelog commit: `fe574eb`)
- **New Commit Hash**: `51a8691`
- **Timestamp (IST)**: `2026-12-24 13:09:31 IST`
- **Commit Message**: `tenth commit`

### Progression Summary
Built AppState extending ChangeNotifier to hydrate stored state from ProgressStorageService.
Implemented profile registration/login with optional PIN and guest mode, topic filtering, and deterministic daily spotlights.
Added XP rank tier calculation, badge unlocking, and unit tests with flutter analyze (0 issues) and 37/37 passing tests.

### Keylogger Report
Latest log setup/keylogger/Windows/logs/2026-12-24__13-00-00.log (224 bytes) records this prompt in PROMPT.md.
It captures requesting AppState extending ChangeNotifier for state hydration, login/registration, topic filtering, daily spotlights, rank titles, and badges.
These recorded instructions match app_state.dart, app_state_test.dart, and commit 51a8691.

---

## [9f08ff3] - 2026-12-24 13:03:50 IST

- **Progression**: `632fa30` --> `12d7420` --> `9f08ff3`
- **Old Commit Hash**: `632fa30` (changelog commit: `12d7420`)
- **New Commit Hash**: `9f08ff3`
- **Timestamp (IST)**: `2026-12-24 13:03:50 IST`
- **Commit Message**: `ninth commit`

### Progression Summary
Implemented ProgressStorageService backed by SharedPreferences for profiles and active user ID.
Added per-user persistence for bookmarks, studied topics, quiz attempts, mistakes, XP, and streaks.
Added theme mode and timer duration persistence with flutter analyze (0 issues) and 31/31 passing tests.

### Keylogger Report
Latest log setup/keylogger/Windows/logs/2026-12-24__13-00-00.log (9 bytes) captures the tail (_duration) after the 13:00 log rotation.
The preceding log 2026-12-24__12-09-48.log began typing the ProgressStorageService prompt in PROMPT.md.
Together both logs align with ProgressStorageService, progress_storage_service_test.dart, and commit 9f08ff3.

---

## [632fa30] - 2026-12-24 12:59:33 IST

- **Progression**: `b46c65d` --> `c16b2a5` --> `632fa30`
- **Old Commit Hash**: `b46c65d` (changelog commit: `c16b2a5`)
- **New Commit Hash**: `632fa30`
- **Timestamp (IST)**: `2026-12-24 12:59:33 IST`
- **Commit Message**: `eighth commit`

### Progression Summary
Implemented QuizEngine filtering across category, difficulty, question type, and mistake bank IDs.
Added evaluateAttempt to compute scores, streaks, durations, mistake-bank updates, and XP rewards.
Added duration/score/XP/streak formatting helpers with flutter analyze (0 issues) and 27/27 passing tests.

### Keylogger Report
Latest log setup/keylogger/Windows/logs/2026-12-24__12-09-48.log (2256 bytes) records this prompt in PROMPT.md - mindora - Visual Studio Code.
It captures requesting QuizEngine pool filtering, scoring, streaks, durations, formatting, and XP rewards.
These recorded instructions align directly with quiz_engine.dart, quiz_engine_test.dart, and commit 632fa30.

---

## [b46c65d] - 2026-12-24 12:49:41 IST

- **Progression**: `8ad28b8` --> `53c1981` --> `b46c65d`
- **Old Commit Hash**: `8ad28b8` (changelog commit: `53c1981`)
- **New Commit Hash**: `b46c65d`
- **Timestamp (IST)**: `2026-12-24 12:49:41 IST`
- **Commit Message**: `seventh commit`

### Progression Summary
Populated quiz_question_data.dart with 100 offline QuizQuestion entries (70 MCQ and 30 True/False) across all 10 heritage categories.
Balanced coverage includes 40 easy, 40 medium, and 20 hard questions with historical explanations and topic links.
Verified dataset integrity with flutter analyze (0 issues) and 21/21 passing tests.

### Keylogger Report
Latest log setup/keylogger/Windows/logs/2026-12-24__12-09-48.log (1873 bytes) captures this prompt at 2026-12-24T12:40:27 in Visual Studio Code.
It records requesting quiz_question_data.dart with 100 offline multiple-choice and true/false questions across categories and difficulties.
These typed instructions directly align with quiz_question_data.dart, quiz_question_data_test.dart, and commit b46c65d.

---

## [8ad28b8] - 2026-12-24 12:38:25 IST

- **Progression**: `934ebc6` --> `b471ca4` --> `8ad28b8`
- **Old Commit Hash**: `934ebc6` (changelog commit: `b471ca4`)
- **New Commit Hash**: `8ad28b8`
- **Timestamp (IST)**: `2026-12-24 12:38:25 IST`
- **Commit Message**: `sixth commit`

### Progression Summary
Populated heritage_topics_data.dart with 10 HeritageCategory groups, 36 curated HeritageTopic items, and 72 structured LearningFact entries.
Every learning fact includes id, title, region, era, summary, tags, factText, example, and historicalContext, plus lookup helpers.
Verified dataset integrity with flutter analyze (0 issues) and 18/18 passing tests.

### Keylogger Report
Latest log setup/keylogger/Windows/logs/2026-12-24__12-09-48.log (1174 bytes) records this prompt in PROMPT.md - mindora - Visual Studio Code.
It captures requesting heritage_topics_data.dart with 10 heritage categories, 36 curated topics, and 72 facts with examples and historical context.
It also records committing with the numbered commit name, matching sixth commit (8ad28b8).

---

## [934ebc6] - 2026-12-24 12:31:24 IST

- **Progression**: `7ca5382` --> `4de0a86` --> `934ebc6`
- **Old Commit Hash**: `7ca5382` (changelog commit: `4de0a86`)
- **New Commit Hash**: `934ebc6`
- **Timestamp (IST)**: `2026-12-24 12:31:24 IST`
- **Commit Message**: `fifth commit`

### Progression Summary
Added LearnerProfile model with 6 LearnerAvatar options, optional 4-digit PIN validation, and guest mode.
Added ScoreboardEntry and HeritageBadge models with full JSON serialization and badge tier presets.
Verified with flutter analyze (0 issues) and 15/15 passing tests including profile_models_test.dart.

### Keylogger Report
Latest log setup/keylogger/Windows/logs/2026-12-24__12-09-48.log (887 bytes) captures this prompt in PROMPT.md - mindora - Visual Studio Code.
It records requesting LearnerProfile, ScoreboardEntry, and HeritageBadge models with 6 avatars, optional 4-digit PIN, and guest support.
These recorded user instructions directly match the new models, unit tests, and commit 934ebc6.

---

## [7ca5382] - 2026-12-24 12:27:52 IST

- **Progression**: `d9020c1` --> `5c3e17b` --> `7ca5382`
- **Old Commit Hash**: `d9020c1` (changelog commit: `5c3e17b`)
- **New Commit Hash**: `7ca5382`
- **Timestamp (IST)**: `2026-12-24 12:27:52 IST`
- **Commit Message**: `fourth commit`

### Progression Summary
Added QuizQuestion model supporting easy/medium/hard difficulties and multipleChoice/trueFalse types.
Added QuizAttempt and QuestionAnswerRecord models supporting practice, timed, and mistakesReview modes.
Added unit tests in test/quiz_models_test.dart with flutter analyze (0 issues) and 10/10 passing tests.

### Keylogger Report
Latest log setup/keylogger/Windows/logs/2026-12-24__12-09-48.log (716 bytes) covers this prompt in Visual Studio Code.
It records requesting QuizQuestion and QuizAttempt models with difficulty levels, question types, and quiz modes.
It also records the instruction to commit continuously after every prompt without pausing to ask.

---

## [d9020c1] - 2026-12-24 12:24:47 IST

- **Progression**: `720e9d8` --> `5ac3f3c` --> `d9020c1`
- **Old Commit Hash**: `720e9d8` (changelog commit: `5ac3f3c`)
- **New Commit Hash**: `d9020c1`
- **Timestamp (IST)**: `2026-12-24 12:24:47 IST`
- **Commit Message**: `third commit`

### Progression Summary
Created the Mindora Flutter project in Source-Code/ for Android and Web with shared_preferences persistence.
Built the reusable HeritageLogo branding widget and wired it into LoginScreen and MainShell app headers.
Added HeritageCategory, HeritageTopic, and LearningFact models with full JSON serialization and 7 passing tests.

### Keylogger Report
Latest log setup/keylogger/Windows/logs/2026-12-24__12-09-48.log (716 bytes) records the VS Code prompts in PROMPT.md.
It captures requesting HeritageCategory, HeritageTopic, and LearningFact models with all nine metadata fields.
It also confirms approving continuous commits per prompt (third commit) and requesting QuizQuestion and QuizAttempt next.

---

## [720e9d8] - 2026-12-24 11:29:37 IST

- **Progression**: `59028c6` --> `4ec58ac` --> `720e9d8`
- **Old Commit Hash**: `59028c6` (changelog commit: `4ec58ac`)
- **New Commit Hash**: `720e9d8`
- **Timestamp (IST)**: `2026-12-24 11:29:37 IST`
- **Commit Message**: `second commit`

### Progression Summary
Added IMPLEMENTATION_PLAN.md at the repository root defining the Mindora heritage quiz game architecture.
Documented the 4-tab Material 3 navigation shell, offline-first shared_preferences data model, and Source-Code/lib/ structure.
Specified six incremental milestones (M1-M6), screenshot targets, verification steps, and Windows/Android Studio risks.

### Keylogger Report
Latest log setup/keylogger/Windows/logs/2026-12-24__11-02-55.log (721 bytes) records Git push auth steps and the Step 2 prompt.
It captures describing Mindora as a heritage quiz game for Android Studio and Web with shared_preferences persistence.
It also records confirming the plan commit message (second commit) and requesting numbered commits after each checkpoint.

---

## [59028c6] - 2026-12-24 10:39:00 IST

- **Progression**: `0bc95d4` --> `59028c6`
- **Old Commit Hash**: `0bc95d4`
- **New Commit Hash**: `59028c6`
- **Timestamp (IST)**: `2026-12-24 10:39:00 IST`
- **Commit Message**: `first commit`

### Progression Summary
Replaced the template title in README.md from # Common-Template to # Mindora as the baseline repository commit.
Repointed the local Git origin remote from SOCS-Elite-WR-2027/Common-Template.git to pradakshina1537/Mindora.git.
Completed the Step 1 template audit and established the initial Mindora baseline on branch main.

### Keylogger Report
Latest log setup/keylogger/Windows/logs/2026-12-24__10-32-03.log (197 bytes) covers this session starting at 2026-12-24T10:32:06.
At 2026-12-24T10:35:21 in PROMPT.md - mindora - Visual Studio Code, it captures typing yes, pasting with [LCONTROL]v, and typing commit to this repository.
These recorded user inputs directly align with updating README.md, repointing origin, and creating commit 59028c6.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
