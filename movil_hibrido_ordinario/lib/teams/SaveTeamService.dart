import 'package:movil_hibrido_ordinario/base/AbstractServiceHandler.dart';
import 'package:movil_hibrido_ordinario/teams/CreateTeamApi.dart';
import 'package:movil_hibrido_ordinario/teams/TeamDto.dart';
import 'package:movil_hibrido_ordinario/teams/UpdateTeamApi.dart';

class SaveTeamService extends AbstractServiceHandler<TeamDto, void> {
  final CreateTeamApi createTeamApi;
  final UpdateTeamApi updateTeamApi;

  SaveTeamService({required this.createTeamApi, required this.updateTeamApi});

  @override
  Future<void> doExecute(TeamDto input) async {
    if (input.id != null) {
      await updateTeamApi.execute(input);
      return;
    }
    await createTeamApi.execute(input);
  }
}
