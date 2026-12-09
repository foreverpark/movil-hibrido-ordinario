import 'package:movil_hibrido_ordinario/base/AbstractApiHandler.dart';
import 'package:movil_hibrido_ordinario/base/Session.dart';

class UserApi extends AbstractApiHandler<void, String> {
  final Session session;

  UserApi({required super.httpClient, required this.session});

  static const String _url = 'http://127.0.0.1:8000/user/me';

  @override
  Future<String> doExecute(void input) {
    return webClientGet(
      _url,
      headers: {'Authorization': 'Bearer ${session.accessToken}'},
    );
  }
}
