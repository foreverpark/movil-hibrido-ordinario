import 'package:flutter/material.dart';
import 'package:movil_hibrido_ordinario/base/Session.dart';
import 'package:movil_hibrido_ordinario/login/LoginApi.dart';
import 'package:movil_hibrido_ordinario/login/LoginScreen.dart';
import 'package:movil_hibrido_ordinario/login/LoginService.dart';
import 'package:movil_hibrido_ordinario/login/UserApi.dart';
import 'package:movil_hibrido_ordinario/members/MembersApi.dart';
import 'package:movil_hibrido_ordinario/members/MembersService.dart';
import 'package:movil_hibrido_ordinario/teams/TeamsApi.dart';
import 'package:movil_hibrido_ordinario/teams/TeamsService.dart';
import 'package:http/http.dart' as http;

void main() {
  final httpClient = http.Client();
  final session = Session();
  final loginService = LoginService(
    loginApi: LoginApi(httpClient: httpClient),
    userApi: UserApi(httpClient: httpClient, session: session),
    session: session,
  );
  final membersService = MembersService(
    membersApi: MembersApi(httpClient: httpClient, session: session),
  );
  final teamsService = TeamsService(
    teamsApi: TeamsApi(httpClient: httpClient, session: session),
  );
  runApp(
    MainApp(
      loginService: loginService,
      membersService: membersService,
      teamsService: teamsService,
    ),
  );
}

class MainApp extends StatelessWidget {
  final LoginService loginService;
  final MembersService membersService;
  final TeamsService teamsService;

  const MainApp({
    super.key,
    required this.loginService,
    required this.membersService,
    required this.teamsService,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: LoginScreen(
        loginService: loginService,
        membersService: membersService,
        teamsService: teamsService,
      ),
    );
  }
}
