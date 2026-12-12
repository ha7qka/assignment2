import 'package:flutter/material.dart';

import 'catalog_screen.dart';
import 'profile_screen.dart';
import 'registration_screen.dart';

/// Bottom tabs: the two A1 screens + the new Registration screen.
class HomeTabs extends StatefulWidget {
  const HomeTabs({super.key});

  @override
  State<HomeTabs> createState() => _HomeTabsState();
}

class _HomeTabsState extends State<HomeTabs> {
  int _index = 0;

  static const List<Widget> _screens = [
    ProfileScreen(),
    CatalogScreen(),
    RegistrationScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
          NavigationDestination(icon: Icon(Icons.store), label: 'Catalog'),
          NavigationDestination(
              icon: Icon(Icons.app_registration), label: 'Register'),
        ],
      ),
    );
  }
}
