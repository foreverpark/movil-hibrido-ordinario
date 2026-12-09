import 'package:flutter/material.dart';
import 'package:movil_hibrido_ordinario/teams/Team.dart';

class AddEditTeamScreen extends StatefulWidget {
  final Team? team;

  const AddEditTeamScreen({super.key, this.team});
  @override
  State<AddEditTeamScreen> createState() => _AddEditTeamScreenState();
}

class _AddEditTeamScreenState extends State<AddEditTeamScreen> {
  late bool active = widget.team?.active ?? true;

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
                TextFormField(initialValue: widget.team?.name),
                Text('Description'),
                TextFormField(initialValue: widget.team?.description),
              ],
            ),
          ),
          ListTile(
            title: const Text('Parent'),
            trailing: OutlinedButton(
              onPressed: () {
                debugPrint('seleccionar equipo'); // get all teams then change state parent field null -> this when sending post
              },
              child: const Text('Select Team'),
            ),
          ),
          ListTile(
            title: const Text('Manager'),
            trailing: OutlinedButton(
              onPressed: () {
                debugPrint(
                  'seleccionar manager',
                ); // get members then put em on a dropdown maybe?
              },
              child: const Text('Select Member'),
            ),
          ),
          ListTile(
            title: const Text('Start Date'),
            trailing: const Text('2026/04/28'),
          ),
          ListTile(
            title: const Text('End Date'),
            trailing: const Text('2026/12/18'),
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
              onPressed: () {
                debugPrint('confirmar equipo'); // post or put or whatever
              },
              child: const Text('Confirm'),
            ),
          ),
        ],
      ),
    );
  }
}
