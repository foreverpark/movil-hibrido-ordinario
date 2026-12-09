import 'dart:convert';

import 'package:movil_hibrido_ordinario/base/AbstractServiceHandler.dart';
import 'package:movil_hibrido_ordinario/base/Session.dart';
import 'package:movil_hibrido_ordinario/login/LoginApi.dart';
import 'package:movil_hibrido_ordinario/login/UserApi.dart';
import 'package:movil_hibrido_ordinario/login/UserCredentialsDto.dart';

class LoginService
    extends AbstractServiceHandler<UserCredentialsDto, AuthResponseDto> {
  final LoginApi loginApi;
  final UserApi userApi;
  final Session session;

  LoginService({
    required this.loginApi,
    required this.userApi,
    required this.session,
  });

  // Atajo de conveniencia: arma las credenciales y delega en execute()
  Future<AuthResponseDto> login(String email, String password) {
    final credentials = UserCredentialsDto(email: email, password: password);
    return execute(credentials);
  }

  // Lógica principal: llama al API de login y convierte el JSON en AuthResponseDto
  @override
  Future<AuthResponseDto> doExecute(UserCredentialsDto input) async {
    final body = await loginApi.execute(input);
    final json = jsonDecode(body) as Map<String, dynamic>;
    final auth = AuthResponseDto.fromJson(json);
    session.accessToken = auth.accessToken;
    final userBody = await userApi.execute(null);
    final userJson = jsonDecode(userBody) as Map<String, dynamic>;
    session.orgId = userJson['memberships'][0]['organization_id'];
    return auth;
  }
}
