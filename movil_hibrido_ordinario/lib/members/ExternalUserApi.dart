import 'package:movil_hibrido_ordinario/base/AbstractApiHandler.dart';
import 'package:movil_hibrido_ordinario/base/Session.dart';

class ExternalUserApi extends AbstractApiHandler<String, String> {
  final Session session;

  ExternalUserApi({required super.httpClient, required this.session});

  static const String _url = 'http://127.0.0.1:8000/user/external';

  @override
  Future<String> doExecute(String input) {
    return webClientGet(
      '$_url?user_email=${Uri.encodeQueryComponent(input)}',
      headers: {'Authorization': 'Bearer ${session.accessToken}'},
    );
  }
}
