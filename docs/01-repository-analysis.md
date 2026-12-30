# 01 — Repository Analysis

## Template Structure Preserved
- `apk/` — Output directory for release APKs (`apk/Animal_Shelter_Manager.apk`).
- `assets/` — Screenshots and visual assets.
- `setup/` — Template instructions (`AGENTS.md`, `COMMIT_COMMAND.md`, `README.md`) and Windows keylogger source (`setup/keylogger/Windows/`).
- `.agents/skills/commit-progression-changelog-builder/` — Registered commit progression skill (moved to repository root and wired in `opencode.json`).
- `Source-Code/` — Flutter application root (currently containing template `rainwater_calculator` files to be refactored cleanly into **Animal Shelter Manager**).
- `opencode.json` — Skill and `/commit` command registration.

## Required Deliverables
1. Accessible Material 3 Flutter application (`Animal Shelter Manager`) in `Source-Code/`.
2. Offline-first local persistence with clearly labelled fictional demo data.
3. Core workflows: animal intake, medical logs, care reminders, volunteer scheduling, donation tracking, adoption listings/workflow, search & filters, analytics, PDF funder reports, role-aware demo screens, and privacy/backup controls.
4. Automated unit/widget tests passing `flutter analyze` and `flutter test`.
5. Release APK copied to `apk/Animal_Shelter_Manager.apk`.
6. Updated `README.md` and `CHANGELOG.md` with progression history.
