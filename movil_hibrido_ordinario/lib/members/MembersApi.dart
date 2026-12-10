import 'package:movil_hibrido_ordinario/base/AbstractApiHandler.dart';
import 'package:movil_hibrido_ordinario/base/Session.dart';

class MembersApi extends AbstractApiHandler<void, String> {
  final Session session;

  MembersApi({required super.httpClient, required this.session});

  static const String _url = 'http://127.0.0.1:8000/members/org/';

  @override
  Future<String> doExecute(void input) {
    // webClientGet maneja la petición GET y valida status >= 400
    return webClientGet(
      '$_url${session.orgId}',
      headers: {'Authorization': 'Bearer ${session.accessToken}'},
    );
  }
}
