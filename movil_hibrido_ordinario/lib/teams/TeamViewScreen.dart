import 'package:flutter/material.dart';

class TeamViewScreen extends StatelessWidget {
  const TeamViewScreen({super.key});

  static const List<String> subTeams = [
    'equipo 1',
    'equipo 2',
    'equipo 3',
  ]; // agarrar de la API despues

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('View Team'), centerTitle: true),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Description'), // get from api
                Text('This is a description. Yada yada yada.'), // get from api
                Text('Last updated on uhhh idk.'), // get from api
              ],
            ),
          ),
          // show all members button goes here
          for (final team in subTeams)
            ListTile(
              title: Text(team),
              subtitle: const Text('7 subteams, 31 members'), // construct from getters probs, subteam.count and members.count
              trailing: OutlinedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const TeamViewScreen()),
                  );
                },
                child: const Text('View'),
              ),
            ),
        ],
      ),
    );
  }
}
