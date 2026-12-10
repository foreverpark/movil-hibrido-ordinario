import 'package:flutter/material.dart';
import 'package:movil_hibrido_ordinario/members/Member.dart';
import 'package:movil_hibrido_ordinario/members/MemberDto.dart';
import 'package:movil_hibrido_ordinario/members/MembersService.dart';
import 'package:movil_hibrido_ordinario/members/SaveMemberService.dart';
import 'package:movil_hibrido_ordinario/teams/Team.dart';
import 'package:movil_hibrido_ordinario/teams/TeamsService.dart';

class AddEditMemberScreen extends StatefulWidget {
  final Member? member;
  final SaveMemberService saveMemberService;
  final MembersService membersService;
  final TeamsService teamsService;

  const AddEditMemberScreen({
    super.key,
    this.member,
    required this.saveMemberService,
    required this.membersService,
    required this.teamsService,
  });
  @override
  State<AddEditMemberScreen> createState() => _AddEditMemberScreenState();
}

class _AddEditMemberScreenState extends State<AddEditMemberScreen> {
  late bool active = widget.member?.active ?? true;
  late String firstName = widget.member?.firstName ?? '';
  late String? middleName = widget.member?.middleName;
  late String lastName = widget.member?.lastName ?? '';
  late String? preferredFirstName = widget.member?.preferredFirstName;
  late String mainEmail = widget.member?.mainEmail ?? '';
  late String? secondaryEmail = widget.member?.secondaryEmail;
  late DateTime commencementDate =
      widget.member?.commencementDate ?? DateTime.now();
  late DateTime? endDate = widget.member?.endDate;
  late DateTime? contractStartDate = widget.member?.contractStartDate;
  late DateTime? contractEndDate = widget.member?.contractEndDate;
  late double? payRate = widget.member?.payRate;
  late String? payFrequency = widget.member?.payFrequency;
  late String? managerId = widget.member?.manager?.id;
  late String? teamId = widget.member?.team?.id;
  late String? platform =
      widget.member?.contactMethods.firstOrNull?['platform'];
  late String? tag = widget.member?.contactMethods.firstOrNull?['tag'];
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
      appBar: AppBar(title: const Text('Add/Edit Member'), centerTitle: true),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Member Name'),
                Text('First Name'),
                TextFormField(
                  initialValue: firstName,
                  onChanged: (value) => firstName = value,
                ),
                Text('Middle Name'),
                TextFormField(
                  initialValue: middleName,
                  onChanged: (value) => middleName = value,
                ),
                Text('Last Name'),
                TextFormField(
                  initialValue: lastName,
                  onChanged: (value) => lastName = value,
                ),
                Text('Preferred Name'),
                TextFormField(
                  initialValue: preferredFirstName,
                  onChanged: (value) => preferredFirstName = value,
                ),
                Text('Contact'),
                Text('Primary Email'),
                TextFormField(
                  initialValue: mainEmail,
                  onChanged: (value) => mainEmail = value,
                ),
                Text('Secondary Email'),
                TextFormField(
                  initialValue: secondaryEmail,
                  onChanged: (value) =>
                      secondaryEmail = value.isEmpty ? null : value,
                ),
              ],
            ),
          ),
          ListTile(
            title: const Text('Contact Methods'),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Row(
              children: [
                Expanded(
                  child: TextFormField(
                    initialValue: platform,
                    decoration: const InputDecoration(hintText: 'Platform'),
                    onChanged: (value) => platform = value,
                  ),
                ),
                Expanded(
                  child: TextFormField(
                    initialValue: tag,
                    decoration: const InputDecoration(hintText: 'Tag'),
                    onChanged: (value) => tag = value,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            title: const Text('Manager'),
            trailing: DropdownButton<String>(
              value: members.any((m) => m.id == managerId) ? managerId : null,
              hint: const Text('Select Member'),
              items: [
                for (final m in members)
                  if (m.id != widget.member?.id)
                    DropdownMenuItem(
                      value: m.id,
                      child: Text('${m.firstName} ${m.lastName}'),
                    ),
              ],
              onChanged: (value) => setState(() => managerId = value),
            ),
          ),
          ListTile(
            title: const Text('Teams'),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Row(
              children: [
                DropdownButton<String>(
                  value: teams.any((t) => t.id == teamId) ? teamId : null,
                  hint: const Text('Select Team'),
                  items: [
                    for (final t in teams)
                      DropdownMenuItem(value: t.id, child: Text(t.name)),
                  ],
                  onChanged: (value) => setState(() => teamId = value),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Pay rate'),
                TextFormField(
                  initialValue: payRate?.toString(),
                  onChanged: (value) => payRate = double.tryParse(value),
                ),
                Text('Pay frequency'),
                TextFormField(
                  initialValue: payFrequency,
                  onChanged: (value) => payFrequency = value,
                ),
              ],
            ),
          ),
          ListTile(
            title: const Text('Start Date'),
            trailing: OutlinedButton(
              onPressed: () async {
                final picked = await pickDate(commencementDate);
                if (picked != null) setState(() => commencementDate = picked);
              },
              child: Text(commencementDate.toString().split(' ')[0]),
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
            title: const Text('Contract Start Date'),
            trailing: OutlinedButton(
              onPressed: () async {
                final picked = await pickDate(contractStartDate);
                if (picked != null) setState(() => contractStartDate = picked);
              },
              child: Text(contractStartDate?.toString().split(' ')[0] ?? '-'),
            ),
          ),
          ListTile(
            title: const Text('Contract End Date'),
            trailing: OutlinedButton(
              onPressed: () async {
                final picked = await pickDate(contractEndDate);
                if (picked != null) setState(() => contractEndDate = picked);
              },
              child: Text(contractEndDate?.toString().split(' ')[0] ?? '-'),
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
                  await widget.saveMemberService.execute(
                    MemberDto(
                      id: widget.member?.id,
                      firstName: firstName,
                      middleName: middleName,
                      lastName: lastName,
                      preferredFirstName: preferredFirstName,
                      mainEmail: mainEmail,
                      secondaryEmail: secondaryEmail,
                      commencementDate: commencementDate,
                      endDate: endDate,
                      contractStartDate: contractStartDate,
                      contractEndDate: contractEndDate,
                      payRate: payRate,
                      payFrequency: payFrequency,
                      managerId: managerId,
                      teamId: teamId,
                      contactMethods: platform == null
                          ? null
                          : [
                              {'platform': platform, 'tag': tag ?? ''},
                            ],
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
