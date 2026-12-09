import 'package:movil_hibrido_ordinario/base/AbstractApiHandler.dart';
import 'package:movil_hibrido_ordinario/base/Session.dart';

class TeamsApi extends AbstractApiHandler<void, String> {
  final Session session;

  TeamsApi({required super.httpClient, required this.session});

  static const String _url = 'http://127.0.0.1:8000/teams/';

  @override
  Future<String> doExecute(void input) {
    return webClientGet(
      '$_url?org_id=${session.orgId}',
      headers: {'Authorization': 'Bearer ${session.accessToken}'},
    );
  }
}
