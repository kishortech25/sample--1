import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/entities.dart';

class ShelterRepository extends ChangeNotifier {
  static const String _storageKey = 'animal_shelter_manager_state_v1';

  UserRole currentRole = UserRole.manager;
  bool isLoading = true;
  bool isOfflineMode = true;
  String? lastError;

  List<Animal> animals = [];
  List<MedicalEvent> medicalEvents = [];
  List<CareReminder> reminders = [];
  List<Volunteer> volunteers = [];
  List<Shift> shifts = [];
  List<Donation> donations = [];
  List<AdoptionApplication> applications = [];

  Future<void> load() async {
    isLoading = true;
    lastError = null;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_storageKey);
      if (raw != null && raw.isNotEmpty) {
        _restoreFromJson(raw);
      } else {
        seedFictionalDemoData();
        await _persist();
      }
    } catch (e) {
      lastError = 'Could not load local records. Using demo data safely.';
      seedFictionalDemoData();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void setRole(UserRole role) {
    currentRole = role;
    notifyListeners();
  }

  void seedFictionalDemoData() {
    final now = DateTime.now();
    animals = [
      Animal(
        id: 'anm-1',
        shelterId: 'DEMO-001',
        name: 'Biscuit',
        species: 'Dog',
        estimatedAge: '2 yrs',
        intakeDate: now.subtract(const Duration(days: 18)),
        source: 'Community Rescue (Demo)',
        conditionNotes: 'Friendly, mild paw scrape healing well.',
        enclosure: 'Kennel A-2',
        careStatus: CareStatus.inTreatment,
        adoptionStatus: AdoptionStatus.notReady,
        temperament: 'Calm and social with staff.',
        careRequirements: 'Daily paw check for 5 more days.',
        photoTag: 'dog',
        listingApproved: false,
      ),
      Animal(
        id: 'anm-2',
        shelterId: 'DEMO-002',
        name: 'Miso',
        species: 'Cat',
        estimatedAge: '1 yr',
        intakeDate: now.subtract(const Duration(days: 32)),
        source: 'Owner Surrender (Demo)',
        conditionNotes: 'Vaccinated, spayed, healthy appetite.',
        enclosure: 'Cat Room C-1',
        careStatus: CareStatus.healthy,
        adoptionStatus: AdoptionStatus.available,
        temperament: 'Playful and curious.',
        careRequirements: 'Indoor home preferred.',
        photoTag: 'cat',
        listingApproved: true,
      ),
      Animal(
        id: 'anm-3',
        shelterId: 'DEMO-003',
        name: 'Pepper',
        species: 'Dog',
        estimatedAge: '4 yrs',
        intakeDate: now.subtract(const Duration(days: 9)),
        source: 'Municipal Transfer (Demo)',
        conditionNotes: 'Requires urgent dental check.',
        enclosure: 'Isolation B-1',
        careStatus: CareStatus.urgentCare,
        adoptionStatus: AdoptionStatus.notReady,
        temperament: 'Shy but gentle.',
        careRequirements: 'Soft food only until vet clearance.',
        photoTag: 'dog',
        listingApproved: false,
      ),
      Animal(
        id: 'anm-4',
        shelterId: 'DEMO-004',
        name: 'Clover',
        species: 'Rabbit',
        estimatedAge: '8 mos',
        intakeDate: now.subtract(const Duration(days: 45)),
        source: 'Foster Return (Demo)',
        conditionNotes: 'Healthy and active.',
        enclosure: 'Small Pets S-3',
        careStatus: CareStatus.healthy,
        adoptionStatus: AdoptionStatus.pending,
        temperament: 'Gentle, enjoys greens.',
        careRequirements: 'Spacious enclosure with hay.',
        photoTag: 'rabbit',
        listingApproved: true,
      ),
    ];

    medicalEvents = [
      MedicalEvent(
        id: 'med-1',
        animalId: 'anm-1',
        type: 'Veterinary Visit',
        notes: 'Demo record: superficial paw pad abrasion cleaned and bandaged.',
        recordedBy: 'Dr. Nair (Demo)',
        recordedAt: now.subtract(const Duration(days: 4)),
        medicationInstructions: 'Follow vet-issued dressing schedule only.',
        followUpDate: now.add(const Duration(days: 2)),
      ),
      MedicalEvent(
        id: 'med-2',
        animalId: 'anm-2',
        type: 'Vaccination',
        notes: 'Demo record: routine booster administered.',
        recordedBy: 'Dr. Nair (Demo)',
        recordedAt: now.subtract(const Duration(days: 20)),
      ),
      MedicalEvent(
        id: 'med-3',
        animalId: 'anm-3',
        type: 'Dental Assessment',
        notes: 'Demo record: scheduled for urgent veterinary review.',
        recordedBy: 'Nurse Rao (Demo)',
        recordedAt: now.subtract(const Duration(days: 1)),
        followUpDate: now.add(const Duration(days: 1)),
      ),
    ];

    reminders = [
      CareReminder(
        id: 'rem-1',
        animalId: 'anm-1',
        title: 'Bandage check for Biscuit',
        dueDate: now.add(const Duration(days: 1)),
        notes: 'Verify paw dressing is clean and dry.',
      ),
      CareReminder(
        id: 'rem-2',
        animalId: 'anm-3',
        title: 'Urgent dental appointment for Pepper',
        dueDate: now.subtract(const Duration(hours: 6)),
        notes: 'Confirm soft diet before transport.',
      ),
      CareReminder(
        id: 'rem-3',
        animalId: 'anm-2',
        title: 'Monthly weight check for Miso',
        dueDate: now.subtract(const Duration(days: 2)),
        completed: true,
        notes: 'Weight logged in clinic sheet.',
      ),
    ];

    volunteers = [
      const Volunteer(
        id: 'vol-1',
        name: 'Aarav Patel (Demo)',
        contactHint: 'ext. 101 (demo)',
        availability: 'Mon, Wed, Sat mornings',
        assignedDuty: 'Dog walking & kennel cleaning',
      ),
      const Volunteer(
        id: 'vol-2',
        name: 'Meera Iyer (Demo)',
        contactHint: 'ext. 102 (demo)',
        availability: 'Tue, Thu, Sun afternoons',
        assignedDuty: 'Cat socialisation & feeding',
      ),
      const Volunteer(
        id: 'vol-3',
        name: 'Kiran Das (Demo)',
        contactHint: 'ext. 103 (demo)',
        availability: 'Weekends',
        assignedDuty: 'Front desk & adoption tours',
      ),
    ];

    final today = DateTime(now.year, now.month, now.day);
    shifts = [
      Shift(
        id: 'shf-1',
        title: 'Morning Feeding & Care',
        start: today.add(const Duration(hours: 8)),
        end: today.add(const Duration(hours: 11)),
        capacity: 2,
        assignedVolunteerIds: ['vol-1'],
        confirmedVolunteerIds: ['vol-1'],
      ),
      Shift(
        id: 'shf-2',
        title: 'Afternoon Socialisation',
        start: today.add(const Duration(hours: 13)),
        end: today.add(const Duration(hours: 16)),
        capacity: 2,
        assignedVolunteerIds: ['vol-2', 'vol-3'],
        confirmedVolunteerIds: ['vol-2'],
      ),
      Shift(
        id: 'shf-3',
        title: 'Evening Kennel Reset',
        start: today.add(const Duration(days: 1, hours: 17)),
        end: today.add(const Duration(days: 1, hours: 19)),
        capacity: 2,
        assignedVolunteerIds: [],
      ),
    ];

    donations = [
      Donation(
        id: 'don-1',
        date: now.subtract(const Duration(days: 12)),
        type: DonationType.bank,
        amountOrQty: 5000,
        currencyOrUnit: 'INR',
        purpose: 'Medical Care Fund',
        donorName: 'Local Friends Trust (Demo)',
        restrictedFund: true,
        isAnonymous: false,
      ),
      Donation(
        id: 'don-2',
        date: now.subtract(const Duration(days: 5)),
        type: DonationType.cash,
        amountOrQty: 1500,
        currencyOrUnit: 'INR',
        purpose: 'General Operations',
        donorName: 'Anonymous',
        isAnonymous: true,
      ),
      Donation(
        id: 'don-3',
        date: now.subtract(const Duration(days: 3)),
        type: DonationType.inKind,
        amountOrQty: 12,
        currencyOrUnit: 'bags',
        purpose: 'Dry Dog & Cat Food',
        donorName: 'PetCare Shop (Demo)',
        isAnonymous: false,
      ),
    ];

    applications = [
      AdoptionApplication(
        id: 'app-1',
        animalId: 'anm-4',
        applicantAlias: 'Applicant #D-204 (Demo)',
        stage: ApplicationStage.approved,
        updatedAt: now.subtract(const Duration(days: 1)),
        responsibleStaff: 'Manager Demo',
        notes: 'Home check completed; awaiting final handover.',
      ),
      AdoptionApplication(
        id: 'app-2',
        animalId: 'anm-2',
        applicantAlias: 'Applicant #D-209 (Demo)',
        stage: ApplicationStage.review,
        updatedAt: now.subtract(const Duration(hours: 10)),
        responsibleStaff: 'Staff Demo',
        notes: 'Initial questionnaire submitted.',
      ),
    ];
  }

  // --- Derived analytics (reconciled with source records) ---
  int get animalsInCareCount =>
      animals.where((a) => a.adoptionStatus != AdoptionStatus.adopted).length;

  int get openShiftsCount => shifts.where((s) => s.isOpen).length;

  int get upcomingRemindersCount =>
      reminders.where((r) => !r.completed).length;

  int get overdueRemindersCount =>
      reminders.where((r) => r.isOverdue(DateTime.now())).length;

  double monetaryTotal({DateTime? from, DateTime? to}) {
    return donations
        .where((d) => d.type.isMonetary)
        .where((d) => from == null || !d.date.isBefore(from))
        .where((d) => to == null || !d.date.isAfter(to))
        .fold(0.0, (sum, d) => sum + d.amountOrQty);
  }

  double inKindCount({DateTime? from, DateTime? to}) {
    return donations
        .where((d) => !d.type.isMonetary)
        .where((d) => from == null || !d.date.isBefore(from))
        .where((d) => to == null || !d.date.isAfter(to))
        .fold(0.0, (sum, d) => sum + d.amountOrQty);
  }

  double totalVolunteerHours({DateTime? from, DateTime? to}) {
    return shifts
        .where((s) => from == null || !s.start.isBefore(from))
        .where((s) => to == null || !s.end.isAfter(to))
        .fold(0.0, (sum, s) => sum + (s.durationHours * s.assignedVolunteerIds.length));
  }

  // --- Mutations with validation ---
  String? addAnimal(Animal animal) {
    final normalizedId = animal.shelterId.trim().toLowerCase();
    if (normalizedId.isEmpty) return 'Shelter ID is required.';
    if (animals.any((a) => a.shelterId.trim().toLowerCase() == normalizedId)) {
      return 'Duplicate Shelter ID "${animal.shelterId}". Use a unique ID.';
    }
    animals.insert(0, animal);
    _persistAndNotify();
    return null;
  }

  void updateAnimalStatus(
    String animalId, {
    CareStatus? careStatus,
    AdoptionStatus? adoptionStatus,
    bool? listingApproved,
  }) {
    final idx = animals.indexWhere((a) => a.id == animalId);
    if (idx == -1) return;
    animals[idx] = animals[idx].copyWith(
      careStatus: careStatus,
      adoptionStatus: adoptionStatus,
      listingApproved: listingApproved,
    );
    _persistAndNotify();
  }

  void addMedicalEvent(MedicalEvent event) {
    medicalEvents.insert(0, event);
    _persistAndNotify();
  }

  void correctMedicalEvent(String eventId, String updatedNotes, String editor) {
    final idx = medicalEvents.indexWhere((e) => e.id == eventId);
    if (idx == -1) return;
    final old = medicalEvents[idx];
    final history = [
      ...old.revisionHistory,
      'Edited by $editor on ${DateTime.now().toIso8601String().substring(0, 16)}: "${old.notes}"',
    ];
    medicalEvents[idx] = old.copyWith(
      notes: updatedNotes,
      revisionHistory: history,
    );
    _persistAndNotify();
  }

  void toggleReminderComplete(String reminderId) {
    final idx = reminders.indexWhere((r) => r.id == reminderId);
    if (idx == -1) return;
    reminders[idx] = reminders[idx].copyWith(completed: !reminders[idx].completed);
    _persistAndNotify();
  }

  void rescheduleReminder(String reminderId, DateTime newDue) {
    final idx = reminders.indexWhere((r) => r.id == reminderId);
    if (idx == -1) return;
    reminders[idx] = reminders[idx].copyWith(dueDate: newDue, completed: false);
    _persistAndNotify();
  }

  String? addShift(Shift newShift) {
    if (!newShift.end.isAfter(newShift.start)) {
      return 'Shift end time must be after start time.';
    }
    final conflict = shifts.any(
      (s) =>
          s.assignedVolunteerIds.any(newShift.assignedVolunteerIds.contains) &&
          s.overlapsWith(newShift),
    );
    if (conflict) {
      return 'One or more assigned volunteers already have an overlapping shift.';
    }
    shifts.add(newShift);
    _persistAndNotify();
    return null;
  }

  String? assignVolunteerToShift(String shiftId, String volunteerId) {
    final idx = shifts.indexWhere((s) => s.id == shiftId);
    if (idx == -1) return 'Shift not found.';
    final shift = shifts[idx];
    if (shift.assignedVolunteerIds.contains(volunteerId)) {
      return 'Volunteer is already assigned to this shift.';
    }
    if (shift.assignedVolunteerIds.length >= shift.capacity) {
      return 'Shift is already at full capacity.';
    }
    final overlap = shifts.any(
      (s) =>
          s.id != shiftId &&
          s.assignedVolunteerIds.contains(volunteerId) &&
          s.overlapsWith(shift),
    );
    if (overlap) {
      return 'Volunteer has an overlapping shift at this time.';
    }
    shifts[idx] = shift.copyWith(
      assignedVolunteerIds: [...shift.assignedVolunteerIds, volunteerId],
    );
    _persistAndNotify();
    return null;
  }

  void confirmAttendance(String shiftId, String volunteerId) {
    final idx = shifts.indexWhere((s) => s.id == shiftId);
    if (idx == -1) return;
    final shift = shifts[idx];
    if (shift.confirmedVolunteerIds.contains(volunteerId)) return;
    shifts[idx] = shift.copyWith(
      confirmedVolunteerIds: [...shift.confirmedVolunteerIds, volunteerId],
    );
    _persistAndNotify();
  }

  String? addDonation(Donation donation) {
    if (donation.amountOrQty <= 0) {
      return 'Donation amount or quantity must be greater than zero.';
    }
    donations.insert(0, donation);
    _persistAndNotify();
    return null;
  }

  void advanceApplication(String appId, ApplicationStage nextStage) {
    final idx = applications.indexWhere((a) => a.id == appId);
    if (idx == -1) return;
    applications[idx] = applications[idx].copyWith(
      stage: nextStage,
      updatedAt: DateTime.now(),
    );
    if (nextStage == ApplicationStage.completed) {
      updateAnimalStatus(
        applications[idx].animalId,
        adoptionStatus: AdoptionStatus.adopted,
      );
      return;
    }
    _persistAndNotify();
  }

  String exportBackupJson({bool includePrivate = false}) {
    return const JsonEncoder.withIndent('  ').convert({
      'schemaVersion': 1,
      'exportedAt': DateTime.now().toIso8601String(),
      'demoDataOnly': true,
      'animals': animals.map((a) => a.toJson()).toList(),
      'donations': donations.map((d) {
        final map = d.toJson();
        if (!includePrivate) map['donorName'] = 'Redacted';
        return map;
      }).toList(),
      if (includePrivate) 'medicalEvents': medicalEvents.map((m) => m.toJson()).toList(),
      if (includePrivate) 'applications': applications.map((a) => a.toJson()).toList(),
      'shifts': shifts.map((s) => s.toJson()).toList(),
    });
  }

  Future<void> resetDemoData() async {
    seedFictionalDemoData();
    await _persist();
    notifyListeners();
  }

  void _restoreFromJson(String raw) {
    final map = jsonDecode(raw) as Map<String, dynamic>;
    animals = (map['animals'] as List<dynamic>? ?? [])
        .map((e) => Animal.fromJson(e as Map<String, dynamic>))
        .toList();
    medicalEvents = (map['medicalEvents'] as List<dynamic>? ?? [])
        .map((e) => MedicalEvent.fromJson(e as Map<String, dynamic>))
        .toList();
    reminders = (map['reminders'] as List<dynamic>? ?? [])
        .map((e) => CareReminder.fromJson(e as Map<String, dynamic>))
        .toList();
    volunteers = (map['volunteers'] as List<dynamic>? ?? [])
        .map((e) => Volunteer.fromJson(e as Map<String, dynamic>))
        .toList();
    shifts = (map['shifts'] as List<dynamic>? ?? [])
        .map((e) => Shift.fromJson(e as Map<String, dynamic>))
        .toList();
    donations = (map['donations'] as List<dynamic>? ?? [])
        .map((e) => Donation.fromJson(e as Map<String, dynamic>))
        .toList();
    applications = (map['applications'] as List<dynamic>? ?? [])
        .map((e) => AdoptionApplication.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    final payload = jsonEncode({
      'animals': animals.map((a) => a.toJson()).toList(),
      'medicalEvents': medicalEvents.map((m) => m.toJson()).toList(),
      'reminders': reminders.map((r) => r.toJson()).toList(),
      'volunteers': volunteers.map((v) => v.toJson()).toList(),
      'shifts': shifts.map((s) => s.toJson()).toList(),
      'donations': donations.map((d) => d.toJson()).toList(),
      'applications': applications.map((a) => a.toJson()).toList(),
    });
    await prefs.setString(_storageKey, payload);
  }

  void _persistAndNotify() {
    notifyListeners();
    _persist();
  }
}
