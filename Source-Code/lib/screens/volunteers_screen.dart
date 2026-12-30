import 'package:flutter/material.dart';
import '../models/entities.dart';
import '../repositories/shelter_repository.dart';
import '../theme/app_theme.dart';
import '../widgets/status_badge.dart';

class VolunteersScreen extends StatelessWidget {
  const VolunteersScreen({super.key, required this.repo});

  final ShelterRepository repo;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Volunteer Profiles (Demo)',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 6),
        ...repo.volunteers.map(
          (v) => Card(
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Color(0xFFE0F2FE),
                child: Icon(Icons.person_outline, color: Color(0xFF0369A1)),
              ),
              title: Text(v.name, style: const TextStyle(fontWeight: FontWeight.w700)),
              subtitle: Text('${v.assignedDuty}\n${v.availability} • ${v.contactHint}'),
              isThreeLine: true,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Shift Schedule',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
            Text(
              '${repo.openShiftsCount} open',
              style: const TextStyle(color: Colors.black54, fontWeight: FontWeight.w600),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ...repo.shifts.map((shift) {
          final filled = shift.assignedVolunteerIds.length;
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          shift.title,
                          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                        ),
                      ),
                      StatusBadge(
                        label: shift.isOpen ? 'Open ($filled/${shift.capacity})' : 'Full ($filled/${shift.capacity})',
                        icon: shift.isOpen ? Icons.event_available : Icons.event_busy,
                        color: shift.isOpen ? ShelterTheme.secondaryAmber : ShelterTheme.healthyGreen,
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${shift.start.toIso8601String().substring(0, 10)} • '
                    '${_hhmm(shift.start)}–${_hhmm(shift.end)} '
                    '(${shift.durationHours.toStringAsFixed(1)}h)',
                    style: const TextStyle(color: Colors.black54),
                  ),
                  const SizedBox(height: 8),
                  if (shift.assignedVolunteerIds.isEmpty)
                    const Text('No volunteers assigned yet.', style: TextStyle(color: Colors.black54))
                  else
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: shift.assignedVolunteerIds.map((vid) {
                        final vol = repo.volunteers.firstWhere(
                          (v) => v.id == vid,
                          orElse: () => Volunteer(
                            id: vid,
                            name: vid,
                            contactHint: '',
                            availability: '',
                            assignedDuty: '',
                          ),
                        );
                        final confirmed = shift.confirmedVolunteerIds.contains(vid);
                        return ActionChip(
                          avatar: Icon(
                            confirmed ? Icons.check_circle : Icons.radio_button_unchecked,
                            size: 16,
                            color: confirmed ? ShelterTheme.healthyGreen : Colors.black45,
                          ),
                          label: Text(vol.name.split(' ').first),
                          onPressed: () {
                            if (!confirmed) {
                              repo.confirmAttendance(shift.id, vid);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Attendance confirmed for ${vol.name}.')),
                              );
                            }
                          },
                        );
                      }).toList(),
                    ),
                  if (shift.isOpen) ...[
                    const SizedBox(height: 10),
                    OutlinedButton.icon(
                      onPressed: () => _showAssignDialog(context, shift),
                      icon: const Icon(Icons.person_add_alt_1),
                      label: const Text('Assign Volunteer'),
                    ),
                  ],
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  void _showAssignDialog(BuildContext context, Shift shift) {
    showDialog(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: Text('Assign to ${shift.title}'),
        children: repo.volunteers
            .map(
              (v) => SimpleDialogOption(
                onPressed: () {
                  final err = repo.assignVolunteerToShift(shift.id, v.id);
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(err ?? 'Assigned ${v.name} to ${shift.title}.'),
                    ),
                  );
                },
                child: Text('${v.name} — ${v.availability}'),
              ),
            )
            .toList(),
      ),
    );
  }

  String _hhmm(DateTime dt) =>
      '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
}
