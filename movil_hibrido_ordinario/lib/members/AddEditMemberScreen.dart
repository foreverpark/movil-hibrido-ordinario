import 'package:flutter/material.dart';
import 'package:movil_hibrido_ordinario/members/Member.dart';

class AddEditMemberScreen extends StatefulWidget {
  final Member? member;

  const AddEditMemberScreen({super.key, this.member});
  @override
  State<AddEditMemberScreen> createState() => _AddEditMemberScreenState();
}

class _AddEditMemberScreenState extends State<AddEditMemberScreen> {
  late bool active = widget.member?.active ?? true;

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
                TextFormField(initialValue: widget.member?.firstName),
                Text('Middle Name'),
                TextFormField(initialValue: widget.member?.middleName),
                Text('Last Name'),
                TextFormField(initialValue: widget.member?.lastName),
                Text('Preferred Name'),
                TextFormField(initialValue: widget.member?.preferredFirstName),
                Text('Contact'),
                Text('Primary Email'),
                TextFormField(initialValue: widget.member?.mainEmail),
                Text('Secondary Email'),
                TextFormField(initialValue: widget.member?.secondaryEmail),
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
                OutlinedButton(
                  onPressed: () {},
                  child: const Text('Select Plataform'),
                ),
                Expanded(child: TextField()),
              ],
            ),
          ),
          ListTile(
            title: const Text('Manager'),
            trailing: OutlinedButton(
              onPressed: () {},
              child: const Text('Select Member'),
            ),
          ),
          ListTile(
            title: const Text('Teams'),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Row(
              children: [
                OutlinedButton(
                  onPressed: () {},
                  child: const Text('Select Team'),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Salary'),
                TextField(),
                Text('Pay rate'),
                TextField(),
              ],
            ),
          ),
          ListTile(
            title: const Text('Start Date'),
            trailing: const Text('2026/11/18'),
          ),
          ListTile(
            title: const Text('End Date'),
            trailing: const Text('2026/12/18'),
          ),
          ListTile(
            title: const Text('Contract Start Date'),
            trailing: const Text('2026/11/18'),
          ),
          ListTile(
            title: const Text('Contract End Date'),
            trailing: const Text('2026/11/30'),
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
              onPressed: () {},
              child: const Text('Confirm'),
            ),
          ),
        ],
      ),
    );
  }
}
