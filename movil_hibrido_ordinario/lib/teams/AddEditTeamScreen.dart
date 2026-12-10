import 'package:flutter/material.dart';
import 'package:movil_hibrido_ordinario/members/Member.dart';
import 'package:movil_hibrido_ordinario/members/MembersService.dart';
import 'package:movil_hibrido_ordinario/teams/SaveTeamService.dart';
import 'package:movil_hibrido_ordinario/teams/Team.dart';
import 'package:movil_hibrido_ordinario/teams/TeamDto.dart';
import 'package:movil_hibrido_ordinario/teams/TeamsService.dart';

class AddEditTeamScreen extends StatefulWidget {
  final Team? team;
  final SaveTeamService saveTeamService;
  final MembersService membersService;
  final TeamsService teamsService;

  const AddEditTeamScreen({
    super.key,
    this.team,
    required this.saveTeamService,
    required this.membersService,
    required this.teamsService,
  });
  @override
  State<AddEditTeamScreen> createState() => _AddEditTeamScreenState();
}

class _AddEditTeamScreenState extends State<AddEditTeamScreen> {
  late bool active = widget.team?.active ?? true;
  late String name = widget.team?.name ?? '';
  late String? description = widget.team?.description;
  late DateTime? startDate = widget.team?.startDate;
  late DateTime? endDate = widget.team?.endDate;
  late String? managerId = widget.team?.managerId;
  late String? parentId = widget.team?.parentId;
  List<Member> members = [];
  List<Team> teams = [];

  @override
  void initState() {
    super.initState();
    widget.membersService.getMembers().then((v) {
      if (mounted) setState(() => members = v);
    });
    widget.teamsService.getTeams().then((v) {
      if (mounted) setState(() => teams = v);
    });
  }

  Future<DateTime?> pickDate(DateTime? date) => showDatePicker(
    context: context,
    initialDate: date ?? DateTime.now(),
    firstDate: DateTime(2000),
    lastDate: DateTime(2100),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add/Edit Team'), centerTitle: true),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Team Name'),
                TextFormField(
                  initialValue: name,
                  onChanged: (value) => name = value,
                ),
                Text('Description'),
                TextFormField(
                  initialValue: description,
                  onChanged: (value) => description = value,
                ),
              ],
            ),
          ),
          ListTile(
            title: const Text('Parent'),
            trailing: DropdownButton<String>(
              value: teams.any((t) => t.id == parentId) ? parentId : null,
              hint: const Text('Select Team'),
              items: [
                for (final t in teams)
                  if (t.id != widget.team?.id)
                    DropdownMenuItem(value: t.id, child: Text(t.name)),
              ],
              onChanged: (value) => setState(() => parentId = value),
            ),
          ),
          ListTile(
            title: const Text('Manager'),
            trailing: DropdownButton<String>(
              value: members.any((m) => m.id == managerId) ? managerId : null,
              hint: const Text('Select Member'),
              items: [
                for (final m in members)
                  DropdownMenuItem(
                    value: m.id,
                    child: Text('${m.firstName} ${m.lastName}'),
                  ),
              ],
              onChanged: (value) => setState(() => managerId = value),
            ),
          ),
          ListTile(
            title: const Text('Start Date'),
            trailing: OutlinedButton(
              onPressed: () async {
                final picked = await pickDate(startDate);
                if (picked != null) setState(() => startDate = picked);
              },
              child: Text(startDate?.toString().split(' ')[0] ?? '-'),
            ),
          ),
          ListTile(
            title: const Text('End Date'),
            trailing: OutlinedButton(
              onPressed: () async {
                final picked = await pickDate(endDate);
                if (picked != null) setState(() => endDate = picked);
              },
              child: Text(endDate?.toString().split(' ')[0] ?? '-'),
            ),
          ),
          ListTile(
            title: const Text('Active'),
            trailing: Switch(
              value: active,
              onChanged: (value) {
                setState(() {
                  active = value;
                });
              },
            ),
          ),
          Center(
            child: OutlinedButton(
              onPressed: () async {
                try {
                  await widget.saveTeamService.execute(
                    TeamDto(
                      id: widget.team?.id,
                      name: name,
                      description: description,
                      startDate: startDate,
                      endDate: endDate,
                      managerId: managerId,
                      parentId: parentId,
                      active: active,
                    ),
                  );
                  if (!context.mounted) return;
                  Navigator.pop(context, true);
                } catch (_) {
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('No se pudo guardar.')),
                  );
                }
              },
              child: const Text('Confirm'),
            ),
          ),
        ],
      ),
    );
  }
}
