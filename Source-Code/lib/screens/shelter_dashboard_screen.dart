import 'package:flutter/material.dart';
import '../models/entities.dart';
import '../repositories/shelter_repository.dart';
import '../theme/app_theme.dart';
import '../widgets/status_badge.dart';

class ShelterDashboardScreen extends StatelessWidget {
  const ShelterDashboardScreen({
    super.key,
    required this.repo,
    required this.onNavigateTab,
  });

  final ShelterRepository repo;
  final void Function(int tabIndex) onNavigateTab;

  @override
  Widget build(BuildContext context) {
    final urgentCount =
        repo.animals.where((a) => a.careStatus == CareStatus.urgentCare).length;
    final availableCount = repo.animals
        .where((a) => a.adoptionStatus == AdoptionStatus.available)
        .length;
    final adoptedCount =
        repo.animals.where((a) => a.adoptionStatus == AdoptionStatus.adopted).length;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: ShelterTheme.primaryTeal.withValues(alpha: 0.08),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const Icon(Icons.pets, size: 32, color: ShelterTheme.primaryTeal),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Demo Shelter Workspace',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Offline-first • Fictional data • Role: ${repo.currentRole.label}',
                        style: const TextStyle(fontSize: 13, color: Colors.black54),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        if (repo.overdueRemindersCount > 0 || urgentCount > 0)
          Card(
            color: ShelterTheme.urgentRed.withValues(alpha: 0.07),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  const Icon(Icons.warning_amber_rounded, color: ShelterTheme.urgentRed),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      '$urgentCount urgent care case(s) and ${repo.overdueRemindersCount} overdue care reminder(s).',
                      style: const TextStyle(
                        color: ShelterTheme.urgentRed,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () => onNavigateTab(1),
                    child: const Text('Review'),
                  ),
                ],
              ),
            ),
          ),
        const SizedBox(height: 8),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 1.35,
          children: [
            _MetricCard(
              title: 'Animals in Care',
              value: '${repo.animalsInCareCount}',
              subtitle: '$urgentCount urgent',
              icon: Icons.pets_outlined,
              color: ShelterTheme.primaryTeal,
              onTap: () => onNavigateTab(1),
            ),
            _MetricCard(
              title: 'Care Reminders',
              value: '${repo.upcomingRemindersCount}',
              subtitle: '${repo.overdueRemindersCount} overdue',
              icon: Icons.medical_services_outlined,
              color: ShelterTheme.secondaryAmber,
              onTap: () => onNavigateTab(1),
            ),
            _MetricCard(
              title: 'Open Shifts',
              value: '${repo.openShiftsCount}',
              subtitle: '${repo.totalVolunteerHours().toStringAsFixed(0)}h logged',
              icon: Icons.calendar_month_outlined,
              color: const Color(0xFF2563EB),
              onTap: () => onNavigateTab(2),
            ),
            _MetricCard(
              title: 'Monetary Donations',
              value: '₹${repo.monetaryTotal().toStringAsFixed(0)}',
              subtitle: '${repo.inKindCount().toStringAsFixed(0)} in-kind units',
              icon: Icons.volunteer_activism_outlined,
              color: ShelterTheme.healthyGreen,
              onTap: () => onNavigateTab(3),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Card(
          child: ListTile(
            leading: const Icon(Icons.favorite_outline, color: ShelterTheme.primaryTeal),
            title: const Text('Adoption Progress', style: TextStyle(fontWeight: FontWeight.w700)),
            subtitle: Text('$availableCount available • $adoptedCount adopted'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => onNavigateTab(4),
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'Upcoming Care Reminders',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 6),
        ...repo.reminders.take(4).map((rem) {
          final isOverdue = rem.isOverdue(DateTime.now());
          return Card(
            child: ListTile(
              title: Text(rem.title, style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text(rem.notes.isEmpty ? 'Follow-up reminder' : rem.notes),
              trailing: StatusBadge(
                label: rem.completed
                    ? 'Done'
                    : isOverdue
                        ? 'Overdue'
                        : 'Scheduled',
                icon: rem.completed
                    ? Icons.check_circle_outline
                    : isOverdue
                        ? Icons.error_outline
                        : Icons.schedule,
                color: rem.completed
                    ? ShelterTheme.healthyGreen
                    : isOverdue
                        ? ShelterTheme.urgentRed
                        : ShelterTheme.secondaryAmber,
              ),
              onTap: () => onNavigateTab(1),
            ),
          );
        }),
      ],
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final String title;
  final String value;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.black54),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Icon(icon, size: 20, color: color),
                ],
              ),
              Text(
                value,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: color),
              ),
              Text(
                subtitle,
                style: const TextStyle(fontSize: 12, color: Colors.black54),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
