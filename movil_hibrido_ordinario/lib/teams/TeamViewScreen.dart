import 'package:flutter/material.dart';
import 'package:movil_hibrido_ordinario/members/Member.dart';
import 'package:movil_hibrido_ordinario/members/MemberViewScreen.dart';
import 'package:movil_hibrido_ordinario/members/MembersService.dart';
import 'package:movil_hibrido_ordinario/members/SaveMemberService.dart';
import 'package:movil_hibrido_ordinario/teams/AddEditTeamScreen.dart';
import 'package:movil_hibrido_ordinario/teams/SaveTeamService.dart';
import 'package:movil_hibrido_ordinario/teams/Team.dart';
import 'package:movil_hibrido_ordinario/teams/TeamMembersService.dart';
import 'package:movil_hibrido_ordinario/teams/TeamsService.dart';

class TeamViewScreen extends StatelessWidget {
  final Team team;
  final SaveTeamService saveTeamService;
  final TeamMembersService teamMembersService;
  final MembersService membersService;
  final TeamsService teamsService;
  final SaveMemberService saveMemberService;

  const TeamViewScreen({
    super.key,
    required this.team,
    required this.saveTeamService,
    required this.teamMembersService,
    required this.membersService,
    required this.teamsService,
    required this.saveMemberService,
  });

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
                    membersService: membersService,
                    teamsService: teamsService,
                  ),
                ),
              ).then((saved) {
                if (saved == true && context.mounted) Navigator.pop(context);
              });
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
                  'Last updated on ${team.updatedAt.toString().split(' ')[0]} by ${team.updatedBy ?? ''}',
                ),
                Text('Subteams'),
              ],
            ),
          ),
          FutureBuilder<List<Team>>(
            future: teamsService.getTeams(),
            builder: (context, snapshot) {
              final teams = snapshot.data ?? <Team>[];
              return Column(
                children: [
                  for (final subTeam in teams.where(
                    (t) => t.parentId == team.id,
                  ))
                    ListTile(
                      title: Text(subTeam.name),
                      subtitle: FutureBuilder<List<Member>>(
                        future: teamMembersService.execute(subTeam.id),
                        builder: (context, members) => Text(
                          '${teams.where((t) => t.parentId == subTeam.id).length} subteams, ${members.data?.length ?? 0} members',
                        ),
                      ),
                      trailing: OutlinedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => TeamViewScreen(
                                team: subTeam,
                                saveTeamService: saveTeamService,
                                teamMembersService: teamMembersService,
                                membersService: membersService,
                                teamsService: teamsService,
                                saveMemberService: saveMemberService,
                              ),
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
          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Text('Members'),
          ),
          FutureBuilder<List<Member>>(
            future: teamMembersService.execute(team.id),
            builder: (context, snapshot) => Column(
              children: [
                for (final member in snapshot.data ?? <Member>[])
                  ListTile(
                    title: Text(
                      '${member.preferredFirstName ?? member.firstName} ${member.preferredLastName ?? member.lastName}',
                    ),
                    subtitle: Text(member.title),
                    trailing: OutlinedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => MemberViewScreen(
                              member: member,
                              saveMemberService: saveMemberService,
                              membersService: membersService,
                              teamsService: teamsService,
                            ),
                          ),
                        );
                      },
                      child: const Text('View'),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
