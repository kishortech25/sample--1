import 'package:flutter/material.dart';
import 'app.dart';
import 'repositories/shelter_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final repo = ShelterRepository();
  await repo.load();
  runApp(AnimalShelterApp(repo: repo));
}
