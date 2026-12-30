import 'package:flutter/material.dart';
import '../models/entities.dart';
import '../repositories/shelter_repository.dart';
import '../theme/app_theme.dart';
import '../widgets/status_badge.dart';

class AdoptionsScreen extends StatelessWidget {
  const AdoptionsScreen({super.key, required this.repo});

  final ShelterRepository repo;

  @override
  Widget build(BuildContext context) {
    final canApprove = repo.currentRole.canApproveListings;
    final canViewApplicants = repo.currentRole.canViewApplicantData;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Public Listing Previews',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 4),
        const Text(
          'Private medical, donor, and applicant records are excluded from public previews.',
          style: TextStyle(fontSize: 12, color: Colors.black54),
        ),
        const SizedBox(height: 8),
        ...repo.animals.map(
          (a) => Card(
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
                          '${a.name} (${a.species} • ${a.estimatedAge})',
                          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                        ),
                      ),
                      StatusBadge(
                        label: a.listingApproved ? 'Approved' : 'Draft',
                        icon: a.listingApproved ? Icons.public : Icons.visibility_off,
                        color: a.listingApproved ? ShelterTheme.healthyGreen : ShelterTheme.secondaryAmber,
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text('Temperament: ${a.temperament.isEmpty ? "Not noted" : a.temperament}'),
                  Text('Care needs: ${a.careRequirements.isEmpty ? "Standard care" : a.careRequirements}'),
                  const SizedBox(height: 8),
                  if (canApprove)
                    OutlinedButton.icon(
                      onPressed: () {
                        repo.updateAnimalStatus(
                          a.id,
                          listingApproved: !a.listingApproved,
                          adoptionStatus: !a.listingApproved && a.adoptionStatus == AdoptionStatus.notReady
                              ? AdoptionStatus.available
                              : null,
                        );
                      },
                      icon: Icon(a.listingApproved ? Icons.unpublished : Icons.verified_outlined),
                      label: Text(a.listingApproved ? 'Unpublish Preview' : 'Approve & Publish'),
                    ),
                ],
              ),
            ),
          ),
        ),
        if (canViewApplicants) ...[
          const SizedBox(height: 16),
          const Text(
            'Adoption Workflow (Staff/Manager Only)',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          ...repo.applications.map((app) {
            final animal = repo.animals.firstWhere(
              (a) => a.id == app.animalId,
              orElse: () => Animal(
                id: app.animalId,
                shelterId: app.animalId,
                name: 'Unknown',
                species: '',
                estimatedAge: '',
                intakeDate: DateTime.now(),
                source: '',
                conditionNotes: '',
                enclosure: '',
                careStatus: CareStatus.intake,
                adoptionStatus: AdoptionStatus.notReady,
              ),
            );
            final nextStages = ApplicationStage.values
                .where((s) => s.index > app.stage.index)
                .toList();

            return Card(
              child: ListTile(
                title: Text('${animal.name} — ${app.applicantAlias}', style: const TextStyle(fontWeight: FontWeight.w700)),
                subtitle: Text(
                  'Stage: ${app.stage.label} • Staff: ${app.responsibleStaff}\n${app.notes}',
                ),
                isThreeLine: true,
                trailing: nextStages.isNotEmpty
                    ? TextButton(
                        onPressed: () => _confirmAdvance(context, app, nextStages.first, animal.name),
                        child: Text('→ ${nextStages.first.label}'),
                      )
                    : const Icon(Icons.check_circle, color: ShelterTheme.healthyGreen),
              ),
            );
          }),
        ],
      ],
    );
  }

  void _confirmAdvance(
    BuildContext context,
    AdoptionApplication app,
    ApplicationStage nextStage,
    String animalName,
  ) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Confirm Status Change'),
        content: Text(
          'Advance ${app.applicantAlias} for $animalName to "${nextStage.label}"?'
          '${nextStage == ApplicationStage.completed ? "\n\nThis will mark $animalName as Adopted." : ""}',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              repo.advanceApplication(app.id, nextStage);
              Navigator.pop(ctx);
            },
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }
}
