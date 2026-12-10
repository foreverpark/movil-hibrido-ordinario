import 'package:flutter/material.dart';
import 'package:movil_hibrido_ordinario/members/AddEditMemberScreen.dart';
import 'package:movil_hibrido_ordinario/members/Member.dart';
import 'package:movil_hibrido_ordinario/members/MemberViewScreen.dart';
import 'package:movil_hibrido_ordinario/members/MembersService.dart';
import 'package:movil_hibrido_ordinario/members/SaveMemberService.dart';
import 'package:movil_hibrido_ordinario/teams/TeamsService.dart';

class MembersScreen extends StatefulWidget {
  final MembersService membersService;
  final SaveMemberService saveMemberService;
  final TeamsService teamsService;

  const MembersScreen({
    super.key,
    required this.membersService,
    required this.saveMemberService,
    required this.teamsService,
  });

  @override
  State<MembersScreen> createState() => _MembersScreenState();
}

class _MembersScreenState extends State<MembersScreen> {
  late Future<List<Member>> _membersFuture;

  @override
  void initState() {
    super.initState();
    _membersFuture = widget.membersService.getMembers();
  }

  void _reload() {
    setState(() {
      _membersFuture = widget.membersService.getMembers();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Members'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AddEditMemberScreen(
                    saveMemberService: widget.saveMemberService,
                    membersService: widget.membersService,
                    teamsService: widget.teamsService,
                  ),
                ),
              ).then((_) => _reload());
            },
          ),
        ],
      ),
      body: FutureBuilder<List<Member>>(
        future: _membersFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('No se pudieron cargar los integrantes.'),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: _reload,
                    child: const Text('Reintentar'),
                  ),
                ],
              ),
            );
          }

          final members = snapshot.data ?? [];
          return ListView.builder(
            itemCount: members.length,
            itemBuilder: (context, index) {
              final member = members[index];
              return ListTile(
                title: Text(
                  '${member.preferredFirstName ?? member.firstName} ${member.preferredLastName ?? member.lastName}',
                ),
                subtitle: Text("${member.title}"),
                trailing: OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => MemberViewScreen(
                          member: member,
                          saveMemberService: widget.saveMemberService,
                          membersService: widget.membersService,
                          teamsService: widget.teamsService,
                        ),
                      ),
                    ).then((_) => _reload());
                  },
                  child: const Text('View'),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
