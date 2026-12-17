import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:rentify/providers/auth_provider.dart';
import 'package:rentify/utils/app_colors.dart';
import 'package:rentify/widgets/custom_bottom_nav_bar.dart';

import 'package:rentify/screens/home/home_screen.dart';
import 'package:rentify/screens/favorites/favorites_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<String> _titles = [
    'Rentify',
    'Search',
    'Add Property',
    'Favorites',
    'Profile',
  ];

  void _changeScreen(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(onSearch: () => _changeScreen(1)),

      const Center(child: Text('Search Screen - Coming soon')),

      const Center(child: Text('Add Property - Coming soon')),

      const FavoritesScreen(),

      const Center(child: Text('Profile Screen - Coming soon')),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _titles[_selectedIndex],
          style: const TextStyle(
            color: AppColors.primary,
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [
          IconButton(
            tooltip: 'Logout',
            icon: const Icon(Icons.logout, color: AppColors.primary),
            onPressed: () {
              context.read<AuthProvider>().logout();
            },
          ),
        ],
      ),

      body: IndexedStack(index: _selectedIndex, children: screens),

      bottomNavigationBar: CustomBottomNavBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _changeScreen,
      ),
    );
  }
}
