// ignore: deprecated_member_use // Keep compatibility with earlier Flutter 3.x SDKs.
import 'package:flutter/material.dart';

import '../models/destination.dart';
import '../widgets/destination_card.dart';

class FavoritesScreen extends StatelessWidget {
  final List<Destination> items;
  final void Function(Destination) open;
  final void Function(Destination) toggle;

  const FavoritesScreen({
    super.key,
    required this.items,
    required this.open,
    required this.toggle,
  });

  @override
  Widget build(BuildContext context) {
    final favorites = items
        .where((destination) => destination.isFavorite)
        .toList();

    if (favorites.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.favorite_border_rounded,
                size: 52,
                color: Colors.blueGrey.shade300,
              ),
              const SizedBox(height: 14),
              const Text(
                'Aucun favori pour le moment',
                style: TextStyle(
                  color: Color(0xFF0A3D62),
                  fontWeight: FontWeight.w700,
                  fontSize: 17,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Touchez le cœur d’une destination pour la retrouver ici.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.blueGrey.shade600),
              ),
            ],
          ),
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: favorites.length,
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 340,
        mainAxisExtent: 252,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemBuilder: (context, index) {
        final destination = favorites[index];
        return DestinationCard(
          d: destination,
          open: () => open(destination),
          toggle: () => toggle(destination),
        );
      },
    );
  }
}
