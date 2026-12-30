enum UserRole { manager, staff, volunteer }

extension UserRoleLabel on UserRole {
  String get label => switch (this) {
    UserRole.manager => 'Manager (Demo)',
    UserRole.staff => 'Shelter Staff (Demo)',
    UserRole.volunteer => 'Volunteer (Demo)',
  };

  bool get canEditMedical => this == UserRole.manager || this == UserRole.staff;
  bool get canApproveListings => this == UserRole.manager;
  bool get canManageDonations => this == UserRole.manager || this == UserRole.staff;
  bool get canViewApplicantData => this == UserRole.manager || this == UserRole.staff;
}

enum CareStatus { intake, underObservation, inTreatment, healthy, urgentCare }

extension CareStatusLabel on CareStatus {
  String get label => switch (this) {
    CareStatus.intake => 'Intake',
    CareStatus.underObservation => 'Observation',
    CareStatus.inTreatment => 'In Treatment',
    CareStatus.healthy => 'Healthy',
    CareStatus.urgentCare => 'Urgent Care',
  };

  String get statusPrefix => switch (this) {
    CareStatus.urgentCare => 'URGENT',
    CareStatus.inTreatment => 'MEDICAL',
    CareStatus.underObservation => 'WATCH',
    CareStatus.intake => 'NEW',
    CareStatus.healthy => 'OK',
  };
}

enum AdoptionStatus { notReady, available, pending, adopted }

extension AdoptionStatusLabel on AdoptionStatus {
  String get label => switch (this) {
    AdoptionStatus.notReady => 'Not Ready',
    AdoptionStatus.available => 'Available',
    AdoptionStatus.pending => 'Pending',
    AdoptionStatus.adopted => 'Adopted',
  };
}

enum DonationType { cash, bank, inKind }

extension DonationTypeLabel on DonationType {
  String get label => switch (this) {
    DonationType.cash => 'Cash',
    DonationType.bank => 'Bank Transfer',
    DonationType.inKind => 'In-Kind',
  };

  bool get isMonetary => this == DonationType.cash || this == DonationType.bank;
}

enum ApplicationStage { enquiry, application, review, approved, completed }

extension ApplicationStageLabel on ApplicationStage {
  String get label => switch (this) {
    ApplicationStage.enquiry => 'Enquiry',
    ApplicationStage.application => 'Application',
    ApplicationStage.review => 'Under Review',
    ApplicationStage.approved => 'Approved',
    ApplicationStage.completed => 'Completed',
  };
}

class Animal {
  const Animal({
    required this.id,
    required this.shelterId,
    required this.name,
    required this.species,
    required this.estimatedAge,
    required this.intakeDate,
    required this.source,
    required this.conditionNotes,
    required this.enclosure,
    required this.careStatus,
    required this.adoptionStatus,
    this.temperament = '',
    this.careRequirements = '',
    this.photoTag = 'paw',
    this.listingApproved = false,
  });

  final String id;
  final String shelterId;
  final String name;
  final String species;
  final String estimatedAge;
  final DateTime intakeDate;
  final String source;
  final String conditionNotes;
  final String enclosure;
  final CareStatus careStatus;
  final AdoptionStatus adoptionStatus;
  final String temperament;
  final String careRequirements;
  final String photoTag;
  final bool listingApproved;

  Animal copyWith({
    String? name,
    String? species,
    String? estimatedAge,
    String? source,
    String? conditionNotes,
    String? enclosure,
    CareStatus? careStatus,
    AdoptionStatus? adoptionStatus,
    String? temperament,
    String? careRequirements,
    bool? listingApproved,
  }) {
    return Animal(
      id: id,
      shelterId: shelterId,
      name: name ?? this.name,
      species: species ?? this.species,
      estimatedAge: estimatedAge ?? this.estimatedAge,
      intakeDate: intakeDate,
      source: source ?? this.source,
      conditionNotes: conditionNotes ?? this.conditionNotes,
      enclosure: enclosure ?? this.enclosure,
      careStatus: careStatus ?? this.careStatus,
      adoptionStatus: adoptionStatus ?? this.adoptionStatus,
      temperament: temperament ?? this.temperament,
      careRequirements: careRequirements ?? this.careRequirements,
      photoTag: photoTag,
      listingApproved: listingApproved ?? this.listingApproved,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'shelterId': shelterId,
    'name': name,
    'species': species,
    'estimatedAge': estimatedAge,
    'intakeDate': intakeDate.toIso8601String(),
    'source': source,
    'conditionNotes': conditionNotes,
    'enclosure': enclosure,
    'careStatus': careStatus.name,
    'adoptionStatus': adoptionStatus.name,
    'temperament': temperament,
    'careRequirements': careRequirements,
    'photoTag': photoTag,
    'listingApproved': listingApproved,
  };

  factory Animal.fromJson(Map<String, dynamic> json) => Animal(
    id: json['id'] as String,
    shelterId: json['shelterId'] as String,
    name: json['name'] as String,
    species: json['species'] as String,
    estimatedAge: json['estimatedAge'] as String,
    intakeDate: DateTime.parse(json['intakeDate'] as String),
    source: json['source'] as String? ?? '',
    conditionNotes: json['conditionNotes'] as String? ?? '',
    enclosure: json['enclosure'] as String? ?? '',
    careStatus: CareStatus.values.firstWhere(
      (e) => e.name == json['careStatus'],
      orElse: () => CareStatus.intake,
    ),
    adoptionStatus: AdoptionStatus.values.firstWhere(
      (e) => e.name == json['adoptionStatus'],
      orElse: () => AdoptionStatus.notReady,
    ),
    temperament: json['temperament'] as String? ?? '',
    careRequirements: json['careRequirements'] as String? ?? '',
    photoTag: json['photoTag'] as String? ?? 'paw',
    listingApproved: json['listingApproved'] as bool? ?? false,
  );
}

class MedicalEvent {
  const MedicalEvent({
    required this.id,
    required this.animalId,
    required this.type,
    required this.notes,
    required this.recordedBy,
    required this.recordedAt,
    this.medicationInstructions = '',
    this.followUpDate,
    this.revisionHistory = const [],
  });

  final String id;
  final String animalId;
  final String type;
  final String notes;
  final String recordedBy;
  final DateTime recordedAt;
  final String medicationInstructions;
  final DateTime? followUpDate;
  final List<String> revisionHistory;

  MedicalEvent copyWith({
    String? type,
    String? notes,
    String? medicationInstructions,
    DateTime? followUpDate,
    List<String>? revisionHistory,
  }) {
    return MedicalEvent(
      id: id,
      animalId: animalId,
      type: type ?? this.type,
      notes: notes ?? this.notes,
      recordedBy: recordedBy,
      recordedAt: recordedAt,
      medicationInstructions: medicationInstructions ?? this.medicationInstructions,
      followUpDate: followUpDate ?? this.followUpDate,
      revisionHistory: revisionHistory ?? this.revisionHistory,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'animalId': animalId,
    'type': type,
    'notes': notes,
    'recordedBy': recordedBy,
    'recordedAt': recordedAt.toIso8601String(),
    'medicationInstructions': medicationInstructions,
    'followUpDate': followUpDate?.toIso8601String(),
    'revisionHistory': revisionHistory,
  };

  factory MedicalEvent.fromJson(Map<String, dynamic> json) => MedicalEvent(
    id: json['id'] as String,
    animalId: json['animalId'] as String,
    type: json['type'] as String,
    notes: json['notes'] as String,
    recordedBy: json['recordedBy'] as String,
    recordedAt: DateTime.parse(json['recordedAt'] as String),
    medicationInstructions: json['medicationInstructions'] as String? ?? '',
    followUpDate: json['followUpDate'] != null
        ? DateTime.parse(json['followUpDate'] as String)
        : null,
    revisionHistory: (json['revisionHistory'] as List<dynamic>? ?? [])
        .map((e) => e.toString())
        .toList(),
  );
}

class CareReminder {
  const CareReminder({
    required this.id,
    required this.animalId,
    required this.title,
    required this.dueDate,
    this.completed = false,
    this.notes = '',
  });

  final String id;
  final String animalId;
  final String title;
  final DateTime dueDate;
  final bool completed;
  final String notes;

  bool isOverdue(DateTime now) => !completed && dueDate.isBefore(now);

  CareReminder copyWith({
    DateTime? dueDate,
    bool? completed,
    String? notes,
  }) => CareReminder(
    id: id,
    animalId: animalId,
    title: title,
    dueDate: dueDate ?? this.dueDate,
    completed: completed ?? this.completed,
    notes: notes ?? this.notes,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'animalId': animalId,
    'title': title,
    'dueDate': dueDate.toIso8601String(),
    'completed': completed,
    'notes': notes,
  };

  factory CareReminder.fromJson(Map<String, dynamic> json) => CareReminder(
    id: json['id'] as String,
    animalId: json['animalId'] as String,
    title: json['title'] as String,
    dueDate: DateTime.parse(json['dueDate'] as String),
    completed: json['completed'] as bool? ?? false,
    notes: json['notes'] as String? ?? '',
  );
}

class Volunteer {
  const Volunteer({
    required this.id,
    required this.name,
    required this.contactHint,
    required this.availability,
    required this.assignedDuty,
  });

  final String id;
  final String name;
  final String contactHint;
  final String availability;
  final String assignedDuty;

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'contactHint': contactHint,
    'availability': availability,
    'assignedDuty': assignedDuty,
  };

  factory Volunteer.fromJson(Map<String, dynamic> json) => Volunteer(
    id: json['id'] as String,
    name: json['name'] as String,
    contactHint: json['contactHint'] as String? ?? '',
    availability: json['availability'] as String? ?? '',
    assignedDuty: json['assignedDuty'] as String? ?? '',
  );
}

class Shift {
  const Shift({
    required this.id,
    required this.title,
    required this.start,
    required this.end,
    required this.capacity,
    required this.assignedVolunteerIds,
    this.confirmedVolunteerIds = const [],
  });

  final String id;
  final String title;
  final DateTime start;
  final DateTime end;
  final int capacity;
  final List<String> assignedVolunteerIds;
  final List<String> confirmedVolunteerIds;

  bool get isOpen => assignedVolunteerIds.length < capacity;
  double get durationHours => end.difference(start).inMinutes / 60.0;

  bool overlapsWith(Shift other) =>
      start.isBefore(other.end) && other.start.isBefore(end);

  Shift copyWith({
    List<String>? assignedVolunteerIds,
    List<String>? confirmedVolunteerIds,
  }) => Shift(
    id: id,
    title: title,
    start: start,
    end: end,
    capacity: capacity,
    assignedVolunteerIds: assignedVolunteerIds ?? this.assignedVolunteerIds,
    confirmedVolunteerIds: confirmedVolunteerIds ?? this.confirmedVolunteerIds,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'start': start.toIso8601String(),
    'end': end.toIso8601String(),
    'capacity': capacity,
    'assignedVolunteerIds': assignedVolunteerIds,
    'confirmedVolunteerIds': confirmedVolunteerIds,
  };

  factory Shift.fromJson(Map<String, dynamic> json) => Shift(
    id: json['id'] as String,
    title: json['title'] as String,
    start: DateTime.parse(json['start'] as String),
    end: DateTime.parse(json['end'] as String),
    capacity: json['capacity'] as int? ?? 1,
    assignedVolunteerIds: (json['assignedVolunteerIds'] as List<dynamic>? ?? [])
        .map((e) => e.toString())
        .toList(),
    confirmedVolunteerIds: (json['confirmedVolunteerIds'] as List<dynamic>? ?? [])
        .map((e) => e.toString())
        .toList(),
  );
}

class Donation {
  const Donation({
    required this.id,
    required this.date,
    required this.type,
    required this.amountOrQty,
    required this.currencyOrUnit,
    required this.purpose,
    this.donorName = 'Anonymous',
    this.restrictedFund = false,
    this.isAnonymous = true,
    this.correctionNote = '',
  });

  final String id;
  final DateTime date;
  final DonationType type;
  final double amountOrQty;
  final String currencyOrUnit;
  final String purpose;
  final String donorName;
  final bool restrictedFund;
  final bool isAnonymous;
  final String correctionNote;

  Map<String, dynamic> toJson() => {
    'id': id,
    'date': date.toIso8601String(),
    'type': type.name,
    'amountOrQty': amountOrQty,
    'currencyOrUnit': currencyOrUnit,
    'purpose': purpose,
    'donorName': donorName,
    'restrictedFund': restrictedFund,
    'isAnonymous': isAnonymous,
    'correctionNote': correctionNote,
  };

  factory Donation.fromJson(Map<String, dynamic> json) => Donation(
    id: json['id'] as String,
    date: DateTime.parse(json['date'] as String),
    type: DonationType.values.firstWhere(
      (e) => e.name == json['type'],
      orElse: () => DonationType.cash,
    ),
    amountOrQty: (json['amountOrQty'] as num).toDouble(),
    currencyOrUnit: json['currencyOrUnit'] as String? ?? 'INR',
    purpose: json['purpose'] as String? ?? '',
    donorName: json['donorName'] as String? ?? 'Anonymous',
    restrictedFund: json['restrictedFund'] as bool? ?? false,
    isAnonymous: json['isAnonymous'] as bool? ?? true,
    correctionNote: json['correctionNote'] as String? ?? '',
  );
}

class AdoptionApplication {
  const AdoptionApplication({
    required this.id,
    required this.animalId,
    required this.applicantAlias,
    required this.stage,
    required this.updatedAt,
    required this.responsibleStaff,
    this.notes = '',
  });

  final String id;
  final String animalId;
  final String applicantAlias;
  final ApplicationStage stage;
  final DateTime updatedAt;
  final String responsibleStaff;
  final String notes;

  AdoptionApplication copyWith({
    ApplicationStage? stage,
    DateTime? updatedAt,
    String? notes,
  }) => AdoptionApplication(
    id: id,
    animalId: animalId,
    applicantAlias: applicantAlias,
    stage: stage ?? this.stage,
    updatedAt: updatedAt ?? this.updatedAt,
    responsibleStaff: responsibleStaff,
    notes: notes ?? this.notes,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'animalId': animalId,
    'applicantAlias': applicantAlias,
    'stage': stage.name,
    'updatedAt': updatedAt.toIso8601String(),
    'responsibleStaff': responsibleStaff,
    'notes': notes,
  };

  factory AdoptionApplication.fromJson(Map<String, dynamic> json) =>
      AdoptionApplication(
        id: json['id'] as String,
        animalId: json['animalId'] as String,
        applicantAlias: json['applicantAlias'] as String,
        stage: ApplicationStage.values.firstWhere(
          (e) => e.name == json['stage'],
          orElse: () => ApplicationStage.enquiry,
        ),
        updatedAt: DateTime.parse(json['updatedAt'] as String),
        responsibleStaff: json['responsibleStaff'] as String? ?? 'Staff',
        notes: json['notes'] as String? ?? '',
      );
}
