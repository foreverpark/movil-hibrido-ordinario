import 'dart:convert';

import 'package:movil_hibrido_ordinario/base/AbstractServiceHandler.dart';
import 'package:movil_hibrido_ordinario/members/Member.dart';
import 'package:movil_hibrido_ordinario/members/MembersApi.dart';

class MembersService extends AbstractServiceHandler<void, List<Member>> {
  final MembersApi membersApi;

  MembersService({required this.membersApi});

  Future<List<Member>> getMembers() {
    return execute(null);
  }

  @override
  Future<List<Member>> doExecute(void input) async {
    final body = await membersApi.execute(null);
    final json = jsonDecode(body) as Map<String, dynamic>;
    final members = json['members'] as List<dynamic>;
    return members
        .map((item) => Member.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
