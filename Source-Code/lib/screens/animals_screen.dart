import 'package:flutter/material.dart';
import '../models/entities.dart';
import '../repositories/shelter_repository.dart';
import '../theme/app_theme.dart';
import '../widgets/status_badge.dart';

class AnimalsScreen extends StatefulWidget {
  const AnimalsScreen({super.key, required this.repo});

  final ShelterRepository repo;

  @override
  State<AnimalsScreen> createState() => _AnimalsScreenState();
}

class _AnimalsScreenState extends State<AnimalsScreen> {
  String _query = '';
  CareStatus? _careFilter;
  AdoptionStatus? _adoptionFilter;

  @override
  Widget build(BuildContext context) {
    final filtered = widget.repo.animals.where((a) {
      final q = _query.trim().toLowerCase();
      final matchesQuery = q.isEmpty ||
          a.name.toLowerCase().contains(q) ||
          a.shelterId.toLowerCase().contains(q) ||
          a.species.toLowerCase().contains(q);
      final matchesCare = _careFilter == null || a.careStatus == _careFilter;
      final matchesAdopt =
          _adoptionFilter == null || a.adoptionStatus == _adoptionFilter;
      return matchesQuery && matchesCare && matchesAdopt;
    }).toList();

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showIntakeDialog(context),
        icon: const Icon(Icons.add),
        label: const Text('New Intake'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 88),
        children: [
          TextField(
            decoration: const InputDecoration(
              hintText: 'Search by Shelter ID, name, or species...',
              prefixIcon: Icon(Icons.search),
            ),
            onChanged: (v) => setState(() => _query = v),
          ),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                FilterChip(
                  label: const Text('All Care'),
                  selected: _careFilter == null,
                  onSelected: (_) => setState(() => _careFilter = null),
                ),
                const SizedBox(width: 6),
                ...CareStatus.values.map(
                  (status) => Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: FilterChip(
                      label: Text(status.label),
                      selected: _careFilter == status,
                      onSelected: (sel) =>
                          setState(() => _careFilter = sel ? status : null),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                FilterChip(
                  label: const Text('All Adoption'),
                  selected: _adoptionFilter == null,
                  onSelected: (_) => setState(() => _adoptionFilter = null),
                ),
                const SizedBox(width: 6),
                ...AdoptionStatus.values.map(
                  (status) => Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: FilterChip(
                      label: Text(status.label),
                      selected: _adoptionFilter == status,
                      onSelected: (sel) =>
                          setState(() => _adoptionFilter = sel ? status : null),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          if (filtered.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(Icons.search_off, size: 36, color: Colors.black38),
                    SizedBox(height: 8),
                    Text('No matching animals found.'),
                  ],
                ),
              ),
            )
          else
            ...filtered.map((animal) => _AnimalCard(
                  animal: animal,
                  onTap: () => _showDetailSheet(context, animal),
                )),
        ],
      ),
    );
  }

  void _showIntakeDialog(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    final idCtrl = TextEditingController();
    final nameCtrl = TextEditingController();
    final speciesCtrl = TextEditingController(text: 'Dog');
    final ageCtrl = TextEditingController();
    final sourceCtrl = TextEditingController();
    final enclosureCtrl = TextEditingController();
    final notesCtrl = TextEditingController();
    String? errorMsg;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Text('New Animal Intake'),
          content: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (errorMsg != null)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Text(
                        errorMsg!,
                        style: const TextStyle(color: ShelterTheme.urgentRed),
                      ),
                    ),
                  TextFormField(
                    controller: idCtrl,
                    decoration: const InputDecoration(labelText: 'Unique Shelter ID *'),
                    validator: (v) =>
                        v == null || v.trim().isEmpty ? 'Required' : null,
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: nameCtrl,
                    decoration: const InputDecoration(labelText: 'Animal Name *'),
                    validator: (v) =>
                        v == null || v.trim().isEmpty ? 'Required' : null,
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: speciesCtrl,
                    decoration: const InputDecoration(labelText: 'Species *'),
                    validator: (v) =>
                        v == null || v.trim().isEmpty ? 'Required' : null,
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: ageCtrl,
                    decoration: const InputDecoration(labelText: 'Estimated Age *'),
                    validator: (v) =>
                        v == null || v.trim().isEmpty ? 'Required' : null,
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: sourceCtrl,
                    decoration: const InputDecoration(labelText: 'Intake Source'),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: enclosureCtrl,
                    decoration: const InputDecoration(labelText: 'Assigned Enclosure'),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: notesCtrl,
                    maxLines: 2,
                    decoration: const InputDecoration(labelText: 'Condition Notes'),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (!formKey.currentState!.validate()) return;
                final err = widget.repo.addAnimal(
                  Animal(
                    id: 'anm-${DateTime.now().millisecondsSinceEpoch}',
                    shelterId: idCtrl.text.trim(),
                    name: nameCtrl.text.trim(),
                    species: speciesCtrl.text.trim(),
                    estimatedAge: ageCtrl.text.trim(),
                    intakeDate: DateTime.now(),
                    source: sourceCtrl.text.trim(),
                    conditionNotes: notesCtrl.text.trim(),
                    enclosure: enclosureCtrl.text.trim(),
                    careStatus: CareStatus.intake,
                    adoptionStatus: AdoptionStatus.notReady,
                  ),
                );
                if (err != null) {
                  setDialogState(() => errorMsg = err);
                } else {
                  Navigator.pop(ctx);
                }
              },
              child: const Text('Save Intake'),
            ),
          ],
        ),
      ),
    );
  }

  void _showDetailSheet(BuildContext context, Animal animal) {
    final events = widget.repo.medicalEvents
        .where((e) => e.animalId == animal.id)
        .toList();
    final reminders = widget.repo.reminders
        .where((r) => r.animalId == animal.id)
        .toList();
    final canEditMed = widget.repo.currentRole.canEditMedical;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.78,
        maxChildSize: 0.94,
        builder: (ctx, scrollCtrl) => ListView(
          controller: scrollCtrl,
          padding: const EdgeInsets.all(16),
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: ShelterTheme.primaryTeal.withValues(alpha: 0.14),
                  child: const Icon(Icons.pets, color: ShelterTheme.primaryTeal, size: 28),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${animal.name} (${animal.shelterId})',
                        style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800),
                      ),
                      Text('${animal.species} • ${animal.estimatedAge} • ${animal.enclosure}'),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                StatusBadge(
                  label: animal.careStatus.label,
                  icon: animal.careStatus == CareStatus.urgentCare
                      ? Icons.warning_amber
                      : Icons.health_and_safety_outlined,
                  color: animal.careStatus == CareStatus.urgentCare
                      ? ShelterTheme.urgentRed
                      : animal.careStatus == CareStatus.healthy
                          ? ShelterTheme.healthyGreen
                          : ShelterTheme.secondaryAmber,
                  semanticsPrefix: animal.careStatus.statusPrefix,
                ),
                StatusBadge(
                  label: animal.adoptionStatus.label,
                  icon: Icons.favorite_outline,
                  color: ShelterTheme.primaryTeal,
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text('Intake Date: ${animal.intakeDate.toIso8601String().substring(0, 10)}'),
            Text('Source: ${animal.source.isEmpty ? "Not specified" : animal.source}'),
            const SizedBox(height: 6),
            Text('Condition Notes: ${animal.conditionNotes.isEmpty ? "None recorded" : animal.conditionNotes}'),
            const Divider(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Medical Log',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                if (canEditMed)
                  TextButton.icon(
                    onPressed: () {
                      Navigator.pop(ctx);
                      _showAddMedicalDialog(context, animal);
                    },
                    icon: const Icon(Icons.add),
                    label: const Text('Add Entry'),
                  ),
              ],
            ),
            if (events.isEmpty)
              const Text('No medical entries recorded yet.', style: TextStyle(color: Colors.black54))
            else
              ...events.map(
                (e) => Card(
                  child: ListTile(
                    title: Text(e.type, style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text(
                      '${e.notes}\nBy ${e.recordedBy} • ${e.recordedAt.toIso8601String().substring(0, 10)}'
                      '${e.medicationInstructions.isNotEmpty ? "\nInstructions: ${e.medicationInstructions}" : ""}'
                      '${e.revisionHistory.isNotEmpty ? "\n(${e.revisionHistory.length} revision(s) recorded)" : ""}',
                    ),
                    isThreeLine: true,
                    trailing: canEditMed
                        ? IconButton(
                            tooltip: 'Correct entry (keeps history)',
                            icon: const Icon(Icons.edit_note),
                            onPressed: () {
                              Navigator.pop(ctx);
                              _showCorrectionDialog(context, e);
                            },
                          )
                        : null,
                  ),
                ),
              ),
            const Divider(height: 24),
            const Text(
              'Care Reminders',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
            if (reminders.isEmpty)
              const Text('No care reminders scheduled.', style: TextStyle(color: Colors.black54))
            else
              ...reminders.map((r) {
                final overdue = r.isOverdue(DateTime.now());
                return Card(
                  child: ListTile(
                    title: Text(r.title),
                    subtitle: Text(
                      'Due: ${r.dueDate.toIso8601String().substring(0, 10)} • '
                      '${r.completed ? "Completed (check notes; no dose auto-claim)" : overdue ? "Overdue" : "Scheduled"}',
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          tooltip: 'Reschedule +1 day',
                          icon: const Icon(Icons.update),
                          onPressed: () {
                            widget.repo.rescheduleReminder(
                              r.id,
                              r.dueDate.add(const Duration(days: 1)),
                            );
                            Navigator.pop(ctx);
                          },
                        ),
                        IconButton(
                          tooltip: r.completed ? 'Mark pending' : 'Mark complete',
                          icon: Icon(
                            r.completed ? Icons.undo : Icons.check_circle_outline,
                          ),
                          onPressed: () {
                            widget.repo.toggleReminderComplete(r.id);
                            Navigator.pop(ctx);
                          },
                        ),
                      ],
                    ),
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }

  void _showAddMedicalDialog(BuildContext context, Animal animal) {
    final typeCtrl = TextEditingController(text: 'Veterinary Visit');
    final notesCtrl = TextEditingController();
    final instrCtrl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Add Medical Log — ${animal.name}'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: typeCtrl,
                decoration: const InputDecoration(labelText: 'Event Type'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: notesCtrl,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'Observations / Notes'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: instrCtrl,
                decoration: const InputDecoration(
                  labelText: 'Prescribed Instructions (from vet only)',
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              if (notesCtrl.text.trim().isEmpty) return;
              widget.repo.addMedicalEvent(
                MedicalEvent(
                  id: 'med-${DateTime.now().millisecondsSinceEpoch}',
                  animalId: animal.id,
                  type: typeCtrl.text.trim(),
                  notes: notesCtrl.text.trim(),
                  recordedBy: widget.repo.currentRole.label,
                  recordedAt: DateTime.now(),
                  medicationInstructions: instrCtrl.text.trim(),
                ),
              );
              Navigator.pop(ctx);
            },
            child: const Text('Save Entry'),
          ),
        ],
      ),
    );
  }

  void _showCorrectionDialog(BuildContext context, MedicalEvent event) {
    final ctrl = TextEditingController(text: event.notes);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Correct Medical Entry'),
        content: TextField(
          controller: ctrl,
          maxLines: 3,
          decoration: const InputDecoration(
            labelText: 'Updated Notes (previous version preserved)',
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              if (ctrl.text.trim().isEmpty) return;
              widget.repo.correctMedicalEvent(
                event.id,
                ctrl.text.trim(),
                widget.repo.currentRole.label,
              );
              Navigator.pop(ctx);
            },
            child: const Text('Save Correction'),
          ),
        ],
      ),
    );
  }
}

class _AnimalCard extends StatelessWidget {
  const _AnimalCard({required this.animal, required this.onTap});

  final Animal animal;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isUrgent = animal.careStatus == CareStatus.urgentCare;
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: isUrgent
                    ? ShelterTheme.urgentRed.withValues(alpha: 0.14)
                    : ShelterTheme.primaryTeal.withValues(alpha: 0.14),
                child: Icon(
                  Icons.pets,
                  color: isUrgent ? ShelterTheme.urgentRed : ShelterTheme.primaryTeal,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${animal.name} • ${animal.shelterId}',
                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${animal.species} • ${animal.estimatedAge} • ${animal.enclosure}',
                      style: const TextStyle(fontSize: 13, color: Colors.black54),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        StatusBadge(
                          label: animal.careStatus.label,
                          icon: isUrgent
                              ? Icons.warning_amber
                              : Icons.health_and_safety_outlined,
                          color: isUrgent
                              ? ShelterTheme.urgentRed
                              : animal.careStatus == CareStatus.healthy
                                  ? ShelterTheme.healthyGreen
                                  : ShelterTheme.secondaryAmber,
                        ),
                        StatusBadge(
                          label: animal.adoptionStatus.label,
                          icon: Icons.favorite_outline,
                          color: ShelterTheme.primaryTeal,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}
