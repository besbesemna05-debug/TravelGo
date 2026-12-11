// ignore: deprecated_member_use // Keep compatibility with earlier Flutter 3.x SDKs.
import 'package:flutter/material.dart';

import '../data/destinations.dart';
import '../models/destination.dart';
import 'detail_screen.dart';
import 'explore_screen.dart';
import 'favorites_screen.dart';
import 'home_screen.dart';
import 'profile_screen.dart';
import 'tunisia_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainState();
}

class _MainState extends State<MainScreen> {
  final items = createDestinations();
  int index = 0;

  static const titles = ['TravelGo', 'Explorer', 'Favoris', 'Profil'];

  void toggle(Destination destination) {
    setState(() => destination.isFavorite = !destination.isFavorite);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          destination.isFavorite
              ? '${destination.name} ajouté aux favoris'
              : '${destination.name} retiré des favoris',
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  Future<void> open(Destination destination) async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute<void>(
        builder: (_) => DestinationDetailScreen(
          destination: destination,
          toggle: () => toggle(destination),
        ),
      ),
    );
    if (mounted) setState(() {});
  }

  void openTunisia() {
    Navigator.push<void>(
      context,
      MaterialPageRoute<void>(
        builder: (_) => TunisiaScreen(items: items, open: open, toggle: toggle),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final favoriteCount = items
        .where((destination) => destination.isFavorite)
        .length;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          titles[index],
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: SafeArea(
        child: IndexedStack(
          index: index,
          children: [
            HomeScreen(
              items: items,
              open: open,
              toggle: toggle,
              tunisia: openTunisia,
            ),
            ExploreScreen(items: items, open: open, toggle: toggle),
            FavoritesScreen(items: items, open: open, toggle: toggle),
            ProfileScreen(count: favoriteCount),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        onDestinationSelected: (value) => setState(() => index = value),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Accueil',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore_rounded),
            label: 'Explorer',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border_rounded),
            selectedIcon: Icon(Icons.favorite_rounded),
            label: 'Favoris',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
