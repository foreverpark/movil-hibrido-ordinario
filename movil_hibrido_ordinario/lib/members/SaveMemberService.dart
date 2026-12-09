import 'dart:convert';

import 'package:movil_hibrido_ordinario/base/AbstractServiceHandler.dart';
import 'package:movil_hibrido_ordinario/members/CreateMemberApi.dart';
import 'package:movil_hibrido_ordinario/members/ExternalUserApi.dart';
import 'package:movil_hibrido_ordinario/members/MemberDto.dart';
import 'package:movil_hibrido_ordinario/members/UpdateMemberApi.dart';

class SaveMemberService extends AbstractServiceHandler<MemberDto, void> {
  final ExternalUserApi externalUserApi;
  final CreateMemberApi createMemberApi;
  final UpdateMemberApi updateMemberApi;

  SaveMemberService({
    required this.externalUserApi,
    required this.createMemberApi,
    required this.updateMemberApi,
  });

  @override
  Future<void> doExecute(MemberDto input) async {
    if (input.id != null) {
      await updateMemberApi.execute(input);
      return;
    }
    final body = await externalUserApi.execute(input.secondaryEmail ?? '');
    final json = jsonDecode(body) as Map<String, dynamic>;
    await createMemberApi.execute({
      ...input.toJson(),
      'user_id': json['user_id'],
    });
  }
}
