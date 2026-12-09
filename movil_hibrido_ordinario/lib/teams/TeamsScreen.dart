import 'package:flutter/material.dart';
import 'package:movil_hibrido_ordinario/teams/AddEditTeamScreen.dart';
import 'package:movil_hibrido_ordinario/teams/Team.dart';
import 'package:movil_hibrido_ordinario/teams/TeamViewScreen.dart';
import 'package:movil_hibrido_ordinario/teams/TeamsService.dart';

class TeamsScreen extends StatefulWidget {
  final TeamsService teamsService;

  const TeamsScreen({super.key, required this.teamsService});
  @override
  State<TeamsScreen> createState() => _TeamsScreenState();
}

class _TeamsScreenState extends State<TeamsScreen> {
  late Future<List<Team>> _teamsFuture;

  @override
  void initState() {
    super.initState();
    _teamsFuture = widget.teamsService.getTeams();
  }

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
      body: FutureBuilder<List<Team>>(
        future: _teamsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return const Center(
              child: Text('No se pudieron cargar los equipos.'),
            );
          }
          final teams = snapshot.data ?? [];
          return ListView(
            children: [
              for (final team in teams)
                ListTile(
                  title: Text(team.name),
                  subtitle: const Text('7 subteams, 31 members'), // construct from getters probs, subteam.count and members.count
                  trailing: OutlinedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => TeamViewScreen(team: team),
                        ),
                      );
                    },
                    child: const Text('View'),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
