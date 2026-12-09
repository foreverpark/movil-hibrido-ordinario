import 'package:flutter/material.dart';
import 'package:movil_hibrido_ordinario/teams/AddEditTeamScreen.dart';
import 'package:movil_hibrido_ordinario/teams/SaveTeamService.dart';
import 'package:movil_hibrido_ordinario/teams/Team.dart';

class TeamViewScreen extends StatelessWidget {
  final Team team;
  final SaveTeamService saveTeamService;

  const TeamViewScreen({
    super.key,
    required this.team,
    required this.saveTeamService,
  });

  static const List<String> subTeams = [
    'equipo 1',
    'equipo 2',
    'equipo 3',
  ]; // agarrar de la API despues

  static const List<String> members = [
    'integrante 1',
    'integrante 2',
    'integrante 3',
  ]; // igual aca

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(team.name),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AddEditTeamScreen(
                    team: team,
                    saveTeamService: saveTeamService,
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Description'),
                Text(team.description ?? ''),
                Text(
                  'Last updated on ${team.updatedAt.toString().split(' ')[0]}',
                ),
                OutlinedButton(
                  onPressed: () {},
                  child: const Text('View all members'),
                ),
                Text('Subteams'),
              ],
            ),
          ),
          for (final team in subTeams)
            ListTile(
              title: Text(team),
              subtitle: const Text('7 subteams, 31 members'), // construct from getters probs, subteam.count and members.count
              trailing: OutlinedButton(
                onPressed: () {},
                child: const Text('View'),
              ),
            ),
          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Text('Members'),
          ),
          for (final member in members)
            ListTile(
              title: Text(member),
              subtitle: const Text('Title'),
              trailing: OutlinedButton(
                onPressed: () {},
                child: const Text('View'),
              ),
            ),
        ],
      ),
    );
  }
}
