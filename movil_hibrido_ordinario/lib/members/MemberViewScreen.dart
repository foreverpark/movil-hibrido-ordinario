import 'package:flutter/material.dart';
import 'package:movil_hibrido_ordinario/members/AddEditMemberScreen.dart';
import 'package:movil_hibrido_ordinario/members/Member.dart';
import 'package:movil_hibrido_ordinario/members/MembersService.dart';
import 'package:movil_hibrido_ordinario/members/SaveMemberService.dart';
import 'package:movil_hibrido_ordinario/teams/TeamsService.dart';

class MemberViewScreen extends StatelessWidget {
  final Member member;
  final SaveMemberService saveMemberService;
  final MembersService membersService;
  final TeamsService teamsService;

  const MemberViewScreen({
    super.key,
    required this.member,
    required this.saveMemberService,
    required this.membersService,
    required this.teamsService,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AddEditMemberScreen(
                    member: member,
                    saveMemberService: saveMemberService,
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
                Text(
                  [
                    member.firstName,
                    member.middleName,
                    member.lastName,
                  ].whereType<String>().join(' '),
                ),
                Text(
                  '(${member.preferredFirstName ?? member.firstName} ${member.preferredLastName ?? member.lastName})',
                ),
                Text(member.mainEmail),
                Text(
                  '${member.commencementDate.toString().split(' ')[0]} - ${member.endDate?.toString().split(' ')[0] ?? ''}',
                ),
                Text('Last updated by ${member.updatedBy ?? ''}'),
                Text('Contact Methods'),
                for (final c in member.contactMethods)
                  Text('${c['platform']} - ${c['tag']}'),
                Text('Manager'),
                if (member.manager != null)
                  Text(
                    '${member.manager!.firstName} ${member.manager!.lastName} - ${member.manager!.title}',
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
