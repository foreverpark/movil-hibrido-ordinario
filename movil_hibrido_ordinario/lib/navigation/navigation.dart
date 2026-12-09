import 'package:flutter/material.dart';
import 'package:movil_hibrido_ordinario/members/MembersService.dart';
import 'package:movil_hibrido_ordinario/members/MembersScreen.dart';
import 'package:movil_hibrido_ordinario/teams/TeamsScreen.dart';
import 'package:movil_hibrido_ordinario/teams/TeamsService.dart';

class NavigatorBar extends StatefulWidget {
  final MembersService membersService;
  final TeamsService teamsService;
  const NavigatorBar({
    super.key,
    required this.membersService,
    required this.teamsService,
  });

  @override
  State<NavigatorBar> createState() => _NavigatorBarState();
}

class _NavigatorBarState extends State<NavigatorBar> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final membersService = widget.membersService;
    final teamsService = widget.teamsService;

    final List<Widget> screens = [
      MembersScreen(membersService: membersService),
      TeamsScreen(teamsService: teamsService),
    ];

    const List<BottomNavigationBarItem> items = [
      BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Members'),
      BottomNavigationBarItem(icon: Icon(Icons.groups), label: 'Teams'),
    ];
    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: items,
      ),
    );
  }
}
