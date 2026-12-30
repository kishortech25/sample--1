# Changelog

All notable changes and commit progressions for **Animal Shelter Manager** are documented in this file.

---

## [609a4d5] - 2026-12-30 10:05:00 IST

- **Progression**: `10b3e39` --> `5b36c83` --> `609a4d5`
- **Old Commit Hash**: `10b3e39`
- **New Commit Hash**: `609a4d5`
- **Timestamp (IST)**: `2026-12-30 10:05:00 IST`
- **Commit Message**: `test(core): add unit and widget tests for shelter workflows`

### Progression Summary
Completed Prompt 14 (Automated tests) in `Source-Code/test/widget_test.dart`.
Added unit tests for duplicate Shelter ID prevention, medical revision history, reminder rescheduling, shift overlap detection, donation reconciliation, and role permissions.
Added a widget test verifying the main dashboard and navigation tabs render properly.

### Keylogger Report
No keylogger log recorded for this session.
The `setup/keylogger/Windows/logs/` directory does not exist in this workspace yet.
All changes were verified via `git commit` output instead.

---

## [10b3e39] - 2026-12-30 10:04:00 IST

- **Progression**: `508c139` --> `c0150f1` --> `10b3e39`
- **Old Commit Hash**: `508c139`
- **New Commit Hash**: `10b3e39`
- **Timestamp (IST)**: `2026-12-30 10:04:00 IST`
- **Commit Message**: `feat(nav): wire 6-tab navigation shell with offline and error states`

### Progression Summary
Completed Prompt 13 (Navigation and states) in `app.dart` and `main.dart`.
Wired all six tabs (`Home`, `Animals`, `Shifts`, `Donate`, `Adopt`, `Reports`) with `IndexedStack` preserving state.
Added loading spinner, retryable error banner, and offline demo badge in the app bar.

### Keylogger Report
No keylogger log recorded for this session.
The `setup/keylogger/Windows/logs/` directory does not exist in this workspace yet.
All changes were verified via `git commit` output instead.

---

## [508c139] - 2026-12-30 10:03:00 IST

- **Progression**: `7c53438` --> `8b1e2c6` --> `508c139`
- **Old Commit Hash**: `7c53438`
- **New Commit Hash**: `508c139`
- **Timestamp (IST)**: `2026-12-30 10:03:00 IST`
- **Commit Message**: `feat(reports): add funder report, role switcher, and privacy-safe backup`

### Progression Summary
Completed Prompt 12 (Reports, roles, and privacy) in `reports_screen.dart`.
Added privacy-safe printable funder report summary excluding donor/medical details by default.
Implemented local-only role switcher and JSON backup export/reset controls with confirmation.

### Keylogger Report
No keylogger log recorded for this session.
The `setup/keylogger/Windows/logs/` directory does not exist in this workspace yet.
All changes were verified via `git commit` output instead.

---

## [7c53438] - 2026-12-30 10:02:00 IST

- **Progression**: `1c97d87` --> `f50acbc` --> `7c53438`
- **Old Commit Hash**: `1c97d87`
- **New Commit Hash**: `7c53438`
- **Timestamp (IST)**: `2026-12-30 10:02:00 IST`
- **Commit Message**: `feat(adoptions): add public listing previews and adoption workflow`

### Progression Summary
Completed Prompt 11 (Adoptions screen) in `adoptions_screen.dart` separating public previews from staff-only workflow.
Added manager approval toggle before publishing public adoption listings.
Required explicit confirmation before advancing application stages or marking an animal as adopted.

### Keylogger Report
No keylogger log recorded for this session.
The `setup/keylogger/Windows/logs/` directory does not exist in this workspace yet.
All changes were verified via `git commit` output instead.

---

## [1c97d87] - 2026-12-30 10:01:00 IST

- **Progression**: `8153696` --> `d0e6add` --> `1c97d87`
- **Old Commit Hash**: `8153696`
- **New Commit Hash**: `1c97d87`
- **Timestamp (IST)**: `2026-12-30 10:01:00 IST`
- **Commit Message**: `feat(donations): track monetary and in-kind donations with restricted funds`

### Progression Summary
Completed Prompt 10 (Donations screen) in `donations_screen.dart` separating monetary and in-kind totals.
Added validated entry dialog supporting cash, bank transfer, in-kind goods, restricted funds, and anonymous donors.
Clearly noted that the app is an offline ledger and does not process live payments.

### Keylogger Report
No keylogger log recorded for this session.
The `setup/keylogger/Windows/logs/` directory does not exist in this workspace yet.
All changes were verified via `git commit` output instead.

---

## [8153696] - 2026-12-30 10:00:00 IST

- **Progression**: `274a9b7` --> `124ac1f` --> `8153696`
- **Old Commit Hash**: `274a9b7`
- **New Commit Hash**: `8153696`
- **Timestamp (IST)**: `2026-12-30 10:00:00 IST`
- **Commit Message**: `feat(volunteers): add profiles, shift scheduling, overlap checks, and attendance`

### Progression Summary
Completed Prompt 09 (Management interfaces / Volunteer shifts) in `volunteers_screen.dart`.
Added volunteer profiles with minimum necessary contact details, availability, and duties.
Implemented shift assignment with overlap detection, capacity limits, and tap-to-confirm attendance.

### Keylogger Report
No keylogger log recorded for this session.
The `setup/keylogger/Windows/logs/` directory does not exist in this workspace yet.
All changes were verified via `git commit` output instead.

---

## [274a9b7] - 2026-12-30 09:59:00 IST

- **Progression**: `bfac642` --> `7f2b51a` --> `274a9b7`
- **Old Commit Hash**: `bfac642`
- **New Commit Hash**: `274a9b7`
- **Timestamp (IST)**: `2026-12-30 09:59:00 IST`
- **Commit Message**: `feat(animals): add searchable profiles, intake form, medical log, and reminders`

### Progression Summary
Completed Prompt 08 (Animal profile screens) in `animals_screen.dart` with search and care/adoption filters.
Added validated animal intake form preventing duplicate Shelter IDs.
Integrated medical log entries with preserved revision history and care reminder rescheduling/completion.

### Keylogger Report
No keylogger log recorded for this session.
The `setup/keylogger/Windows/logs/` directory does not exist in this workspace yet.
All changes were verified via `git commit` output instead.

---

## [bfac642] - 2026-12-30 09:58:00 IST

- **Progression**: `d7030a2` --> `71015db` --> `bfac642`
- **Old Commit Hash**: `d7030a2`
- **New Commit Hash**: `bfac642`
- **Timestamp (IST)**: `2026-12-30 09:58:00 IST`
- **Commit Message**: `feat(dashboard): add offline repository and shelter dashboard`

### Progression Summary
Completed Prompt 07 (Shelter dashboard) with `ShelterDashboardScreen` linking cards to core tabs.
Created `ShelterRepository` with offline `shared_preferences` JSON persistence and clearly labelled fictional demo data.
Displayed animals in care, urgent care alerts, care reminders, open shifts, adoption progress, and monetary vs. in-kind donations.

### Keylogger Report
No keylogger log recorded for this session.
The `setup/keylogger/Windows/logs/` directory does not exist in this workspace yet.
All changes were verified via `git commit` output instead.

---

## [d7030a2] - 2026-12-30 09:57:00 IST

- **Progression**: `0eee0c3` --> `581a8f5` --> `d7030a2`
- **Old Commit Hash**: `0eee0c3`
- **New Commit Hash**: `d7030a2`
- **Timestamp (IST)**: `2026-12-30 09:57:00 IST`
- **Commit Message**: `feat(ui): add accessible Material 3 theme and status badges`

### Progression Summary
Completed Prompt 06 (Design system) with an accessible Material 3 theme in `app_theme.dart`.
Added `StatusBadge` widget pairing icons, text labels, and semantics so statuses never rely on colour alone.
Configured 48dp minimum touch targets for buttons and consistent card/navigation styling.

### Keylogger Report
No keylogger log recorded for this session.
The `setup/keylogger/Windows/logs/` directory does not exist in this workspace yet.
All changes were verified via `git commit` output instead.

---

## [0eee0c3] - 2026-12-30 09:56:00 IST

- **Progression**: `75c4ae0` --> `a05c856` --> `0eee0c3`
- **Old Commit Hash**: `75c4ae0`
- **New Commit Hash**: `0eee0c3`
- **Timestamp (IST)**: `2026-12-30 09:56:00 IST`
- **Commit Message**: `feat(arch): define shelter domain models and rename package`

### Progression Summary
Completed Prompt 05 (Project architecture) by renaming `pubspec.yaml` to `animal_shelter_manager`.
Created `Source-Code/lib/models/entities.dart` with typed models for animals, medical logs, reminders, volunteers, shifts, donations, and adoptions.
Added stable IDs, role permissions, JSON serialization, and copyWith helpers for offline-first state.

### Keylogger Report
No keylogger log recorded for this session.
The `setup/keylogger/Windows/logs/` directory does not exist in this workspace yet.
All changes were verified via `git commit` output instead.

---

## [75c4ae0] - 2026-12-30 09:55:10 IST

- **Progression**: `43a4071` --> `224210e` --> `75c4ae0`
- **Old Commit Hash**: `43a4071`
- **New Commit Hash**: `75c4ae0`
- **Timestamp (IST)**: `2026-12-30 09:55:10 IST`
- **Commit Message**: `chore(env): verify toolchain and select free packages`

### Progression Summary
Completed Prompt 04 (Environment verification) in `docs/04-environment-verification.md`.
Verified Git, installed JDK 17 via winget, and started Python 3.12 installation.
Selected free, open-source packages avoiding any paid dependencies.

### Keylogger Report
No keylogger log recorded for this session.
The `setup/keylogger/Windows/logs/` directory does not exist in this workspace yet.
All changes were verified via `git commit` output instead.

---

## [43a4071] - 2026-12-30 09:54:40 IST

- **Progression**: `6aa798c` --> `7716f2c` --> `43a4071`
- **Old Commit Hash**: `6aa798c`
- **New Commit Hash**: `43a4071`
- **Timestamp (IST)**: `2026-12-30 09:54:40 IST`
- **Commit Message**: `docs(plan): add offline-first Flutter milestone plan`

### Progression Summary
Completed Prompt 03 (Implementation plan) in `docs/03-implementation-plan.md`.
Prioritised a working offline-first Flutter prototype with fictional demonstration records.
Mapped out all six development phases from setup through final APK submission.

### Keylogger Report
No keylogger log recorded for this session.
The `setup/keylogger/Windows/logs/` directory does not exist in this workspace yet.
All changes were verified via `git commit` output instead.

---

## [6aa798c] - 2026-12-30 09:54:13 IST

- **Progression**: `f956f46` --> `7b23b3d` --> `6aa798c`
- **Old Commit Hash**: `f956f46`
- **New Commit Hash**: `6aa798c`
- **Timestamp (IST)**: `2026-12-30 09:54:13 IST`
- **Commit Message**: `docs(scope): define shelter workflows and acceptance criteria`

### Progression Summary
Completed Prompt 02 (Requirements and scope) in `docs/02-requirements-and-scope.md`.
Defined target roles (shelter staff, volunteers, managers) and all six core workflows.
Documented clear acceptance criteria for intake, medical logs, shifts, donations, adoptions, and funder reports.

### Keylogger Report
No keylogger log recorded for this session.
The `setup/keylogger/Windows/logs/` directory does not exist in this workspace yet.
All changes were verified via `git commit` output instead.

---

## [f956f46] - 2026-12-30 09:53:33 IST

- **Progression**: `3d6546c` --> `f956f46`
- **Old Commit Hash**: `3d6546c`
- **New Commit Hash**: `f956f46`
- **Timestamp (IST)**: `2026-12-30 09:53:33 IST`
- **Commit Message**: `chore(setup): analyze repository and move .agents to root`

### Progression Summary
Completed Prompt 01 (Repository analysis) by documenting the Common-Template layout and required deliverables in `docs/01-repository-analysis.md`.
Moved `.agents/` from `setup/.agents/` to the repository root so it is auto-discovered properly.
Updated `opencode.json` to register `./.agents/skills` and commit-progression-changelog-builder.

### Keylogger Report
No keylogger log recorded for this session.
The `setup/keylogger/Windows/logs/` directory does not exist in this workspace yet.
All changes were verified via `git status` and `git commit` output instead.

---
