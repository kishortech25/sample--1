# 04 — Environment Verification

## Toolchain Check
- **Git**: Available (`C:\Program Files\Git\cmd\git.exe`)
- **JDK 17**: Installed via `winget` (`EclipseAdoptium.Temurin.17.JDK` 17.0.21.102)
- **Python 3.12**: Installing via `winget` for `update_changelog.py`
- **Flutter SDK**: Checked local PATH and common directories; to be configured and verified with `flutter doctor` before final APK build.
- **Android SDK / Gradle**: Configured alongside Flutter Android toolchain.
- **Agent Registration**: `commit-progression-changelog-builder` registered at `.agents/skills/` and wired in `opencode.json`.

## Package Selection (Free & Open-Source)
- **State & Persistence**: `shared_preferences` (local JSON persistence, offline-first, no paid dependencies) with clean repository interfaces ready for SQLite (`sqflite` / `path`) migration.
- **UI**: Flutter Material 3 (`uses-material-design: true`).
- **Reporting / Export**: Pure-Dart structured report builder + printable/shareable report preview (zero paid SDKs).
- **Testing**: `flutter_test` and `flutter_lints`.
