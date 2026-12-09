import 'package:movil_hibrido_ordinario/base/AbstractApiHandler.dart';
import 'package:movil_hibrido_ordinario/base/Session.dart';

class TeamMembersApi extends AbstractApiHandler<String, String> {
  final Session session;

  TeamMembersApi({required super.httpClient, required this.session});

  static const String _url = 'http://127.0.0.1:8000/members/team/';

  @override
  Future<String> doExecute(String input) {
    return webClientGet(
      '$_url$input?org_id=${session.orgId}',
      headers: {'Authorization': 'Bearer ${session.accessToken}'},
    );
  }
}
