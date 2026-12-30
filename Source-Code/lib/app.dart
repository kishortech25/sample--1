import 'package:flutter/material.dart';
import 'repositories/shelter_repository.dart';
import 'screens/adoptions_screen.dart';
import 'screens/animals_screen.dart';
import 'screens/donations_screen.dart';
import 'screens/reports_screen.dart';
import 'screens/shelter_dashboard_screen.dart';
import 'screens/volunteers_screen.dart';
import 'theme/app_theme.dart';

class AnimalShelterApp extends StatefulWidget {
  const AnimalShelterApp({super.key, required this.repo});

  final ShelterRepository repo;

  @override
  State<AnimalShelterApp> createState() => _AnimalShelterAppState();
}

class _AnimalShelterAppState extends State<AnimalShelterApp> {
  int _index = 0;

  static const _titles = [
    'Animal Shelter Manager',
    'Animals & Medical Log',
    'Volunteers & Shifts',
    'Donations Ledger',
    'Adoptions',
    'Reports & Privacy',
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Animal Shelter Manager',
      debugShowCheckedModeBanner: false,
      theme: ShelterTheme.light(),
      home: AnimatedBuilder(
        animation: widget.repo,
        builder: (context, _) {
          final repo = widget.repo;
          return Scaffold(
            appBar: AppBar(
              title: Text(_titles[_index]),
              actions: [
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: Chip(
                    avatar: const Icon(Icons.cloud_off, size: 16),
                    label: const Text('Offline Demo', style: TextStyle(fontSize: 11)),
                    visualDensity: VisualDensity.compact,
                  ),
                ),
              ],
            ),
            body: repo.isLoading
                ? const Center(child: CircularProgressIndicator())
                : Column(
                    children: [
                      if (repo.lastError != null)
                        MaterialBanner(
                          content: Text(repo.lastError!),
                          leading: const Icon(Icons.error_outline, color: ShelterTheme.urgentRed),
                          actions: [
                            TextButton(
                              onPressed: () => repo.load(),
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      Expanded(
                        child: IndexedStack(
                          index: _index,
                          children: [
                            ShelterDashboardScreen(
                              repo: repo,
                              onNavigateTab: (i) => setState(() => _index = i),
                            ),
                            AnimalsScreen(repo: repo),
                            VolunteersScreen(repo: repo),
                            DonationsScreen(repo: repo),
                            AdoptionsScreen(repo: repo),
                            ReportsScreen(repo: repo),
                          ],
                        ),
                      ),
                    ],
                  ),
            bottomNavigationBar: NavigationBar(
              selectedIndex: _index,
              onDestinationSelected: (i) => setState(() => _index = i),
              destinations: const [
                NavigationDestination(icon: Icon(Icons.dashboard_outlined), selectedIcon: Icon(Icons.dashboard), label: 'Home'),
                NavigationDestination(icon: Icon(Icons.pets_outlined), selectedIcon: Icon(Icons.pets), label: 'Animals'),
                NavigationDestination(icon: Icon(Icons.groups_outlined), selectedIcon: Icon(Icons.groups), label: 'Shifts'),
                NavigationDestination(icon: Icon(Icons.volunteer_activism_outlined), selectedIcon: Icon(Icons.volunteer_activism), label: 'Donate'),
                NavigationDestination(icon: Icon(Icons.favorite_outline), selectedIcon: Icon(Icons.favorite), label: 'Adopt'),
                NavigationDestination(icon: Icon(Icons.assessment_outlined), selectedIcon: Icon(Icons.assessment), label: 'Reports'),
              ],
            ),
          );
        },
      ),
    );
  }
}
