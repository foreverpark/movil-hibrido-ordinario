import 'package:flutter/material.dart';
import 'package:movil_hibrido_ordinario/login/LoginApi.dart';
import 'package:movil_hibrido_ordinario/login/LoginScreen.dart';
import 'package:movil_hibrido_ordinario/login/LoginService.dart';
import 'package:movil_hibrido_ordinario/members/MembersApi.dart';
import 'package:movil_hibrido_ordinario/members/MembersService.dart';
import 'package:http/http.dart' as http;

void main() {
  final httpClient = http.Client();
  final loginService = LoginService(loginApi: LoginApi(httpClient: httpClient));
  final membersService = MembersService(
    membersApi: MembersApi(httpClient: httpClient),
  );
  runApp(MainApp(loginService: loginService, membersService: membersService));
}

class MainApp extends StatelessWidget {
  final LoginService loginService;
  final MembersService membersService;

  const MainApp({
    super.key,
    required this.loginService,
    required this.membersService,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: LoginScreen(
        loginService: loginService,
        membersService: membersService,
      ),
    );
  }
}
