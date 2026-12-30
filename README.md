# Animal Shelter Manager

> **Offline-first Flutter prototype** for managing animal shelter workflows — intake, medical logs, care reminders, volunteer shifts, donations, adoptions, and privacy-safe funder reports — using clearly labelled fictional demo data.

![Platform](https://img.shields.io/badge/Platform-Android-0F6B66?style=flat-square&logo=android)
![Flutter](https://img.shields.io/badge/Flutter-3.50.4-02569B?style=flat-square&logo=flutter)
![Tests](https://img.shields.io/badge/Tests-7%2F7%20Passed-15803D?style=flat-square)
![Analyze](https://img.shields.io/badge/Analyze-0%20Errors%20%7C%200%20Warnings-15803D?style=flat-square)
![Mode](https://img.shields.io/badge/Mode-Offline--First%20Demo-D97706?style=flat-square)

---

## Release APK

- **File:** [`apk/Animal_Shelter_Manager.apk`](apk/Animal_Shelter_Manager.apk)
- **Size:** `48.6 MB` (`50,910,563` bytes)
- **Build:** `flutter build apk --release`
- **Verification:** `flutter analyze` (0 errors, 0 warnings) • `flutter test` (7/7 passed)

---

## Key Features

### 1. Shelter Dashboard
- Live overview of **animals in care**, **urgent care cases**, **upcoming/overdue care reminders**, **open shifts**, **adoption progress**, and **reconciled monetary vs. in-kind donation totals**.
- Actionable cards link directly to the relevant tabs.
- Persistent **Offline Demo** indicator and current role badge.

### 2. Animal Profiles, Intake & Medical Logs
- Search by **Shelter ID**, **name**, or **species**, with horizontal filters for **care status** and **adoption status**.
- Validated **New Animal Intake** form that enforces required fields and **prevents duplicate Shelter IDs**.
- **Medical Log** recording veterinary visits, vaccinations, treatments, author, timestamps, and vet-issued medication instructions — **never auto-generates diagnoses or dosages**.
- **Correction history** preserves prior notes when editing medical entries.
- **Care Reminders** with **reschedule (+1 day)** and **complete/undo** toggles, clearly distinguishing **Overdue**, **Scheduled**, and **Done** without relying on colour alone.

### 3. Volunteer Management & Shift Scheduling
- Minimal volunteer profiles (name, internal contact hint, availability, assigned duty).
- Shift schedule showing open vs. full capacity.
- **Overlap detection** prevents assigning a volunteer to conflicting shifts.
- **Capacity limits** and **tap-to-confirm attendance** chips.

### 4. Donations Ledger
- Tracks **cash**, **bank transfer**, and **in-kind** donations with date, amount/quantity, currency/unit, purpose, **restricted fund** flag, and **anonymous donor** option.
- Strictly separates **monetary totals** from **in-kind unit counts**.
- Offline ledger only — **does not process live payments**.

### 5. Adoptions & Public Listing Previews
- **Public Listing Previews** show only approved safe fields (species, age, temperament, care requirements) and **exclude confidential medical, donor, and applicant records**.
- **Manager approval toggle** required before publishing a listing.
- **Adoption Workflow** (Staff/Manager only) tracks stages (`Enquiry → Application → Under Review → Approved → Completed`) with **confirmation dialogs** before changing animal status to `Adopted`.

### 6. Reports, Role-Aware Demo & Privacy Controls
- **Printable Funder Report** summary (copyable text) with aggregate counts, volunteer hours, and reconciled donation breakdown — **excludes private donor and medical details by default**.
- **Local-only Demo Role Switcher:** `Manager`, `Staff`, and `Volunteer` (permission-gated UI actions).
- **Backup & Reset:** Export redacted or full JSON backup to clipboard; restore fictional demo data with confirmation.

---

## Accessibility & UX
- **Material 3** theme with large touch targets (`>= 48dp`).
- Status badges pair **icons + text labels + semantic labels** so urgent/medical states never rely on colour alone.
- Loading indicator, retryable error banner, and offline demo badge built into the navigation shell.

---

## Project Architecture

```text
.
├── apk/
│   └── Animal_Shelter_Manager.apk    # Verified release APK (48.6 MB)
├── docs/                             # Planning, scope, plan & environment docs
├── .agents/                          # Registered commit-progression-changelog-builder skill
├── setup/                            # Template instructions & Windows keylogger source
├── Source-Code/
│   ├── lib/
│   │   ├── models/entities.dart      # Typed domain models, enums & role permissions
│   │   ├── repositories/
│   │   │   └── shelter_repository.dart # Offline JSON persistence & demo seed data
│   │   ├── theme/app_theme.dart      # Accessible Material 3 theme
│   │   ├── widgets/status_badge.dart # Icon + text + semantics status badge
│   │   ├── screens/                  # Dashboard, Animals, Volunteers, Donations, Adoptions, Reports
│   │   ├── app.dart                  # 6-tab navigation shell & state handling
│   │   └── main.dart                 # App entry point
│   ├── test/widget_test.dart         # Unit & widget tests (7/7 passing)
│   └── pubspec.yaml                  # animal_shelter_manager dependencies
├── CHANGELOG.md                      # Commit progression history
└── README.md
```

---

## Getting Started (Build from Source)

### Prerequisites
- **Flutter SDK** `3.50.4` (or compatible stable)
- **JDK 17** (`Eclipse Adoptium Temurin 17`)
- **Android SDK** (`platform-tools`, `platforms;android-35` / `36`, `build-tools`)

### Commands
```powershell
cd Source-Code
flutter pub get
flutter analyze
flutter test
flutter build apk --release
Copy-Item build\app\outputs\flutter-apk\app-release.apk ..\apk\Animal_Shelter_Manager.apk -Force
```

---

## Verification Summary

| Check | Result |
|---|---|
| `flutter pub get` | Passed |
| `flutter analyze` | **0 errors, 0 warnings** (10 `info` deprecation notices for `material_ui` import) |
| `flutter test` | **7/7 passed** (duplicate ID prevention, medical revision history, reminder rescheduling, shift overlap detection, donation reconciliation, role permissions, widget rendering) |
| `flutter build apk --release` | **Succeeded** (`48.6 MB`) |

---

## Demo Scope & Production Backend Requirements

- **Demo Scope:** This student prototype runs entirely **offline** on-device with **fictional demo data** persisted via `shared_preferences`. Role switching is **local-only** for demonstration.
- **Production Requirements:** Real multi-user deployment requires a secure backend with **server-enforced authentication/authorization (RBAC)**, encrypted database storage, authenticated sync, audit logs, and secure media storage.
- **Privacy:** Never commit real animal/donor/applicant records, secrets, API keys, or private photos to Git.

---

## Changelog & Submission

All commit progressions are recorded in [`CHANGELOG.md`](CHANGELOG.md) using the registered `commit-progression-changelog-builder` skill in `.agents/skills/`.
