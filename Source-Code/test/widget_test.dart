import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:animal_shelter_manager/app.dart';
import 'package:animal_shelter_manager/models/entities.dart';
import 'package:animal_shelter_manager/repositories/shelter_repository.dart';

void main() {
  late ShelterRepository repo;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    repo = ShelterRepository();
    repo.isLoading = false;
    repo.seedFictionalDemoData();
  });

  test('prevents duplicate shelter IDs on intake', () {
    final err = repo.addAnimal(
      Animal(
        id: 'anm-dup',
        shelterId: 'DEMO-001',
        name: 'Duplicate',
        species: 'Dog',
        estimatedAge: '1 yr',
        intakeDate: DateTime.now(),
        source: 'Test',
        conditionNotes: '',
        enclosure: 'A-1',
        careStatus: CareStatus.intake,
        adoptionStatus: AdoptionStatus.notReady,
      ),
    );
    expect(err, isNotNull);
    expect(err, contains('Duplicate'));
  });

  test('preserves revision history when correcting medical log entries', () {
    final event = repo.medicalEvents.first;
    final originalNotes = event.notes;
    repo.correctMedicalEvent(event.id, 'Updated demo observation', 'Staff Demo');
    expect(repo.medicalEvents.first.notes, 'Updated demo observation');
    expect(repo.medicalEvents.first.revisionHistory.length, 1);
    expect(repo.medicalEvents.first.revisionHistory.first, contains(originalNotes));
  });

  test('reschedules care reminders and resets completion flag', () {
    final rem = repo.reminders.firstWhere((r) => r.completed);
    final newDate = DateTime.now().add(const Duration(days: 3));
    repo.rescheduleReminder(rem.id, newDate);
    final updated = repo.reminders.firstWhere((r) => r.id == rem.id);
    expect(updated.completed, isFalse);
    expect(updated.dueDate, newDate);
  });

  test('rejects overlapping shift assignments for the same volunteer', () {
    final first = repo.shifts.first;
    final err = repo.addShift(
      Shift(
        id: 'shf-overlap',
        title: 'Conflicting Shift',
        start: first.start.add(const Duration(minutes: 30)),
        end: first.end.add(const Duration(minutes: 30)),
        capacity: 1,
        assignedVolunteerIds: [first.assignedVolunteerIds.first],
      ),
    );
    expect(err, isNotNull);
    expect(err, contains('overlapping'));
  });

  test('separates monetary and in-kind donation totals accurately', () {
    final beforeMonetary = repo.monetaryTotal();
    final beforeInKind = repo.inKindCount();

    expect(
      repo.addDonation(
        Donation(
          id: 'don-test-1',
          date: DateTime.now(),
          type: DonationType.cash,
          amountOrQty: 500,
          currencyOrUnit: 'INR',
          purpose: 'Vaccines',
        ),
      ),
      isNull,
    );
    expect(
      repo.addDonation(
        Donation(
          id: 'don-test-2',
          date: DateTime.now(),
          type: DonationType.inKind,
          amountOrQty: 4,
          currencyOrUnit: 'blankets',
          purpose: 'Winter bedding',
        ),
      ),
      isNull,
    );

    expect(repo.monetaryTotal(), beforeMonetary + 500);
    expect(repo.inKindCount(), beforeInKind + 4);
  });

  test('enforces role permission flags for manager, staff, and volunteer', () {
    expect(UserRole.manager.canApproveListings, isTrue);
    expect(UserRole.staff.canApproveListings, isFalse);
    expect(UserRole.staff.canEditMedical, isTrue);
    expect(UserRole.volunteer.canEditMedical, isFalse);
    expect(UserRole.volunteer.canViewApplicantData, isFalse);
  });

  testWidgets('renders Animal Shelter Manager dashboard and navigation tabs', (tester) async {
    await tester.pumpWidget(AnimalShelterApp(repo: repo));
    await tester.pumpAndSettle();

    expect(find.text('Animal Shelter Manager'), findsOneWidget);
    expect(find.text('Demo Shelter Workspace'), findsOneWidget);
    expect(find.text('Animals'), findsOneWidget);
    expect(find.text('Reports'), findsOneWidget);
  });
}
