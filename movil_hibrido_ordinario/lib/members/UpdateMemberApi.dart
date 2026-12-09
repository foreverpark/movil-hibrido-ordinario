import 'package:movil_hibrido_ordinario/base/AbstractApiHandler.dart';
import 'package:movil_hibrido_ordinario/base/Session.dart';
import 'package:movil_hibrido_ordinario/members/MemberDto.dart';

class UpdateMemberApi extends AbstractApiHandler<MemberDto, String> {
  final Session session;

  UpdateMemberApi({required super.httpClient, required this.session});

  static const String _url = 'http://127.0.0.1:8000/members/';

  @override
  Future<String> doExecute(MemberDto input) {
    return webClientPatch(
      '$_url${input.id}?org_id=${session.orgId}',
      input.toJson(),
      headers: {'Authorization': 'Bearer ${session.accessToken}'},
    );
  }
}
