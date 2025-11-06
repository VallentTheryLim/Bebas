import 'package:flutter/material.dart';
import 'sightings_page.dart';
import 'articles_page.dart';
import 'species_page.dart';
import 'threats_page.dart';
import 'actions_page.dart';
import 'settings_page.dart';

class Shell extends StatefulWidget {
  const Shell({super.key});

  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  int _index = 0;

  final _pages = const [
    SightingsPage(),   
    ArticlesPage(),    
    SpeciesPage(),     
    ThreatsPage(),     
    ActionsPage(),     
    SettingsPage(),    
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home),
            label: 'Homepage',
          ),
          NavigationDestination(
            icon: Icon(Icons.public),
            label: 'Articles',
          ),
          NavigationDestination(
            icon: Icon(Icons.pets),
            label: 'Species',
          ),
          NavigationDestination(
            icon: Icon(Icons.warning_amber_rounded),
            label: 'Threats',
          ),
          NavigationDestination(
            icon: Icon(Icons.volunteer_activism),
            label: 'Actions',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
