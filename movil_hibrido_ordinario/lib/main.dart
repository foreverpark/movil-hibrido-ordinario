import 'package:flutter/material.dart';
import 'package:movil_hibrido_ordinario/base/Session.dart';
import 'package:movil_hibrido_ordinario/login/LoginApi.dart';
import 'package:movil_hibrido_ordinario/login/LoginScreen.dart';
import 'package:movil_hibrido_ordinario/login/LoginService.dart';
import 'package:movil_hibrido_ordinario/login/UserApi.dart';
import 'package:movil_hibrido_ordinario/members/CreateMemberApi.dart';
import 'package:movil_hibrido_ordinario/members/ExternalUserApi.dart';
import 'package:movil_hibrido_ordinario/members/MembersApi.dart';
import 'package:movil_hibrido_ordinario/members/MembersService.dart';
import 'package:movil_hibrido_ordinario/members/SaveMemberService.dart';
import 'package:movil_hibrido_ordinario/members/UpdateMemberApi.dart';
import 'package:movil_hibrido_ordinario/teams/CreateTeamApi.dart';
import 'package:movil_hibrido_ordinario/teams/SaveTeamService.dart';
import 'package:movil_hibrido_ordinario/teams/TeamMembersApi.dart';
import 'package:movil_hibrido_ordinario/teams/TeamMembersService.dart';
import 'package:movil_hibrido_ordinario/teams/TeamsApi.dart';
import 'package:movil_hibrido_ordinario/teams/TeamsService.dart';
import 'package:movil_hibrido_ordinario/teams/UpdateTeamApi.dart';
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
  final saveMemberService = SaveMemberService(
    externalUserApi: ExternalUserApi(httpClient: httpClient, session: session),
    createMemberApi: CreateMemberApi(httpClient: httpClient, session: session),
    updateMemberApi: UpdateMemberApi(httpClient: httpClient, session: session),
  );
  final saveTeamService = SaveTeamService(
    createTeamApi: CreateTeamApi(httpClient: httpClient, session: session),
    updateTeamApi: UpdateTeamApi(httpClient: httpClient, session: session),
  );
  final teamMembersService = TeamMembersService(
    teamMembersApi: TeamMembersApi(httpClient: httpClient, session: session),
  );
  runApp(
    MainApp(
      loginService: loginService,
      membersService: membersService,
      teamsService: teamsService,
      saveMemberService: saveMemberService,
      saveTeamService: saveTeamService,
      teamMembersService: teamMembersService,
    ),
  );
}

class MainApp extends StatelessWidget {
  final LoginService loginService;
  final MembersService membersService;
  final TeamsService teamsService;
  final SaveMemberService saveMemberService;
  final SaveTeamService saveTeamService;
  final TeamMembersService teamMembersService;

  const MainApp({
    super.key,
    required this.loginService,
    required this.membersService,
    required this.teamsService,
    required this.saveMemberService,
    required this.saveTeamService,
    required this.teamMembersService,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen(
        loginService: loginService,
        membersService: membersService,
        teamsService: teamsService,
        saveMemberService: saveMemberService,
        saveTeamService: saveTeamService,
        teamMembersService: teamMembersService,
      ),
    );
  }
}
