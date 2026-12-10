import 'dart:convert';

import 'package:movil_hibrido_ordinario/base/AbstractServiceHandler.dart';
import 'package:movil_hibrido_ordinario/teams/Team.dart';
import 'package:movil_hibrido_ordinario/teams/TeamsApi.dart';

class TeamsService extends AbstractServiceHandler<void, List<Team>> {
  final TeamsApi teamsApi;

  TeamsService({required this.teamsApi});

  Future<List<Team>> getTeams() {
    return execute(null);
  }

  @override
  Future<List<Team>> doExecute(void input) async {
    final body = await teamsApi.execute(null);
    final teams = jsonDecode(body) as List<dynamic>;
    return teams
        .map((item) => Team.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
