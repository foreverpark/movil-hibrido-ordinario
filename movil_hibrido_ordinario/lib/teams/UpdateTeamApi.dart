import 'package:movil_hibrido_ordinario/base/AbstractApiHandler.dart';
import 'package:movil_hibrido_ordinario/base/Session.dart';
import 'package:movil_hibrido_ordinario/teams/TeamDto.dart';

class UpdateTeamApi extends AbstractApiHandler<TeamDto, String> {
  final Session session;

  UpdateTeamApi({required super.httpClient, required this.session});

  static const String _url = 'http://127.0.0.1:8000/teams/';

  @override
  Future<String> doExecute(TeamDto input) {
    return webClientPatch(
      '$_url${input.id}?org_id=${session.orgId}',
      input.toJson(),
      headers: {'Authorization': 'Bearer ${session.accessToken}'},
    );
  }
}
