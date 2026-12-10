import 'package:movil_hibrido_ordinario/base/AbstractApiHandler.dart';
import 'package:movil_hibrido_ordinario/base/Session.dart';

class CreateMemberApi extends AbstractApiHandler<Map<String, dynamic>, String> {
  final Session session;

  CreateMemberApi({required super.httpClient, required this.session});

  static const String _url = 'http://127.0.0.1:8000/members/';

  @override
  Future<String> doExecute(Map<String, dynamic> input) {
    return webClientPost(
      '$_url?org_id=${session.orgId}',
      {...input, 'organization_id': session.orgId},
      headers: {'Authorization': 'Bearer ${session.accessToken}'},
    );
  }
}
