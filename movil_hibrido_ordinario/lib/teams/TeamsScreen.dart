import 'package:flutter/material.dart';
import 'package:movil_hibrido_ordinario/teams/AddEditTeamScreen.dart';
import 'package:movil_hibrido_ordinario/teams/TeamViewScreen.dart';

class TeamsScreen extends StatelessWidget {
  const TeamsScreen({super.key});

  // Placeholder data until there's a TeamsService to load real teams.
  static const List<String> teams = [
    'equipo 1',
    'equipo 2',
    'equipo 3',
    'equipo 4',
  ]; // agarrar de la API despues

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Teams'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AddEditTeamScreen()),
              );
            },
          ),
        ],
      ),
      body: ListView(
        children: [
          for (final team in teams)
            ListTile(
              title: Text(team),
              subtitle: const Text('7 subteams, 31 members'), // construct from getters probs, subteam.count and members.count
              trailing: OutlinedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const TeamViewScreen()),
                  );
                },
                child: const Text('View'),
              ),
            ),
        ],
      ),
    );
  }
}
