import 'package:movil_hibrido_ordinario/base/AbstractApiHandler.dart';
import 'package:movil_hibrido_ordinario/login/UserCredentialsDto.dart';

class LoginApi extends AbstractApiHandler<UserCredentialsDto, String> {
  LoginApi({required super.httpClient});

  static const String _url = 'http://127.0.0.1:8000/auth/login';

  @override
  Future<String> doExecute(UserCredentialsDto input) async {
    // webClientPost maneja la petición POST y valida status >= 400
    return await webClientPost(_url, input.toJson());
  }
}
