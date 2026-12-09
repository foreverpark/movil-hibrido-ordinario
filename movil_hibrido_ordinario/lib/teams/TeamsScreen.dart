import 'package:flutter/material.dart';
import 'package:movil_hibrido_ordinario/members/Member.dart';
import 'package:movil_hibrido_ordinario/members/MembersService.dart';
import 'package:movil_hibrido_ordinario/members/SaveMemberService.dart';
import 'package:movil_hibrido_ordinario/teams/AddEditTeamScreen.dart';
import 'package:movil_hibrido_ordinario/teams/SaveTeamService.dart';
import 'package:movil_hibrido_ordinario/teams/Team.dart';
import 'package:movil_hibrido_ordinario/teams/TeamMembersService.dart';
import 'package:movil_hibrido_ordinario/teams/TeamViewScreen.dart';
import 'package:movil_hibrido_ordinario/teams/TeamsService.dart';

class TeamsScreen extends StatefulWidget {
  final TeamsService teamsService;
  final SaveTeamService saveTeamService;
  final TeamMembersService teamMembersService;
  final MembersService membersService;
  final SaveMemberService saveMemberService;

  const TeamsScreen({
    super.key,
    required this.teamsService,
    required this.saveTeamService,
    required this.teamMembersService,
    required this.membersService,
    required this.saveMemberService,
  });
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

  void _reload() {
    setState(() {
      _teamsFuture = widget.teamsService.getTeams();
    });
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
                MaterialPageRoute(
                  builder: (_) => AddEditTeamScreen(
                    saveTeamService: widget.saveTeamService,
                    membersService: widget.membersService,
                    teamsService: widget.teamsService,
                  ),
                ),
              ).then((_) => _reload());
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
                  subtitle: FutureBuilder<List<Member>>(
                    future: widget.teamMembersService.execute(team.id),
                    builder: (context, members) => Text(
                      '${teams.where((t) => t.parentId == team.id).length} subteams, ${members.data?.length ?? 0} members',
                    ),
                  ),
                  trailing: OutlinedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => TeamViewScreen(
                            team: team,
                            saveTeamService: widget.saveTeamService,
                            teamMembersService: widget.teamMembersService,
                            membersService: widget.membersService,
                            teamsService: widget.teamsService,
                            saveMemberService: widget.saveMemberService,
                          ),
                        ),
                      ).then((_) => _reload());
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
