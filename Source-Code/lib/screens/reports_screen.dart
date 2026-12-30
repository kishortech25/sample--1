import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/entities.dart';
import '../repositories/shelter_repository.dart';
import '../theme/app_theme.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key, required this.repo});

  final ShelterRepository repo;

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  bool _includePrivate = false;

  @override
  Widget build(BuildContext context) {
    final repo = widget.repo;
    final intakeCount = repo.animals.length;
    final inCareCount = repo.animalsInCareCount;
    final adoptedCount =
        repo.animals.where((a) => a.adoptionStatus == AdoptionStatus.adopted).length;
    final volHours = repo.totalVolunteerHours();
    final monetary = repo.monetaryTotal();
    final inKind = repo.inKindCount();

    final reportSummary = '''
ANIMAL SHELTER MANAGER — FUNDER REPORT (DEMO)
Generated: ${DateTime.now().toIso8601String().substring(0, 10)}
Mode: Offline local demo (aggregate metrics only; no private donor or medical details)

Activity Summary:
- Total Intakes: $intakeCount
- Currently in Care: $inCareCount
- Completed Adoptions: $adoptedCount
- Volunteer Hours Logged: ${volHours.toStringAsFixed(1)} h

Donation Breakdown (Reconciled):
- Monetary Donations (Cash + Bank): INR ${monetary.toStringAsFixed(2)}
- In-Kind Donations: ${inKind.toStringAsFixed(0)} unit(s)
''';

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Aggregate Analytics & Funder Report',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 8),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: SelectableText(
              reportSummary.trim(),
              style: const TextStyle(fontFamily: 'monospace', fontSize: 12.5, height: 1.45),
            ),
          ),
        ),
        const SizedBox(height: 8),
        ElevatedButton.icon(
          onPressed: () {
            Clipboard.setData(ClipboardData(text: reportSummary.trim()));
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Funder report summary copied (privacy-safe).')),
            );
          },
          icon: const Icon(Icons.copy),
          label: const Text('Copy Printable Funder Report'),
        ),
        const Divider(height: 28),
        const Text(
          'Local-Only Demo Role Switcher',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 4),
        const Text(
          'Real multi-user deployments require server-enforced permissions and authenticated sync.',
          style: TextStyle(fontSize: 12, color: Colors.black54),
        ),
        const SizedBox(height: 8),
        SegmentedButton<UserRole>(
          segments: const [
            ButtonSegment(value: UserRole.manager, label: Text('Manager')),
            ButtonSegment(value: UserRole.staff, label: Text('Staff')),
            ButtonSegment(value: UserRole.volunteer, label: Text('Volunteer')),
          ],
          selected: {repo.currentRole},
          onSelectionChanged: (sel) => repo.setRole(sel.first),
        ),
        const Divider(height: 28),
        const Text(
          'Privacy & Backup Controls',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Include private donor/medical records in export'),
          subtitle: const Text('Keep off by default when sharing outside the shelter.'),
          value: _includePrivate,
          onChanged: repo.currentRole == UserRole.manager
              ? (v) => setState(() => _includePrivate = v)
              : null,
        ),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () {
                  final json = repo.exportBackupJson(includePrivate: _includePrivate);
                  Clipboard.setData(ClipboardData(text: json));
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        _includePrivate
                            ? 'Full backup JSON copied to clipboard.'
                            : 'Redacted backup JSON copied to clipboard.',
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.download_outlined),
                label: const Text('Export JSON'),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(foregroundColor: ShelterTheme.urgentRed),
                onPressed: () async {
                  final confirm = await showDialog<bool>(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: const Text('Reset Demo Data?'),
                      content: const Text(
                        'This restores the clearly labelled fictional dataset and clears local edits.',
                      ),
                      actions: [
                        TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
                        ElevatedButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Reset')),
                      ],
                    ),
                  );
                  if (confirm == true) {
                    await repo.resetDemoData();
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Demo dataset restored.')),
                      );
                    }
                  }
                },
                icon: const Icon(Icons.restore),
                label: const Text('Reset Demo'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
