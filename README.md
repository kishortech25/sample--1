# Animal Shelter Manager

Offline-first Flutter prototype built on **Common-Template** for managing animal shelter workflows using clearly labelled fictional demo data.

## Features Implemented
- **Shelter Dashboard**: Live summary of animals in care, urgent care alerts, upcoming/overdue care reminders, open shifts, adoption progress, and monetary vs. in-kind donations.
- **Animals & Medical Log**: Searchable cards, care/adoption filters, validated intake form preventing duplicate Shelter IDs, medical log entries with preserved revision history, and care reminder rescheduling/completion.
- **Volunteers & Shifts**: Minimal volunteer profiles, shift capacity limits, overlap detection, and tap-to-confirm attendance.
- **Donations Ledger**: Separate monetary (cash/bank) and in-kind tracking, restricted fund flags, anonymous donors, and validation (offline ledger only; no payment processing).
- **Adoptions**: Public listing previews excluding confidential data, manager approval toggle, and staff/manager adoption workflow with confirmation dialogs before changing animal status.
- **Reports & Privacy**: Reconciled aggregate funder report summary (privacy-safe by default), local-only role switcher (`Manager`, `Staff`, `Volunteer`), redacted/full JSON backup export, and demo data reset.

## Setup & Commands
```powershell
cd Source-Code
flutter pub get
flutter analyze
flutter test
flutter build apk --release
```
Copy the release APK to `apk/Animal_Shelter_Manager.apk`.

## Environment Notes
- **JDK 17** and **Python 3.12** were installed via `winget`.
- **Flutter SDK** and **Android SDK** were not present on this machine, so `flutter analyze`, `flutter test`, and `flutter build apk --release` have **not** been executed here yet.
- Real multi-user deployments require a backend with server-enforced permissions and authenticated sync.
