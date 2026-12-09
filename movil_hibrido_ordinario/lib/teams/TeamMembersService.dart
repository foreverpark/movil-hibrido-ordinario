import 'dart:convert';

import 'package:movil_hibrido_ordinario/base/AbstractServiceHandler.dart';
import 'package:movil_hibrido_ordinario/members/Member.dart';
import 'package:movil_hibrido_ordinario/teams/TeamMembersApi.dart';

class TeamMembersService extends AbstractServiceHandler<String, List<Member>> {
  final TeamMembersApi teamMembersApi;

  TeamMembersService({required this.teamMembersApi});

  @override
  Future<List<Member>> doExecute(String input) async {
    final body = await teamMembersApi.execute(input);
    final members = jsonDecode(body) as List<dynamic>;
    return members
        .map((item) => Member.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
