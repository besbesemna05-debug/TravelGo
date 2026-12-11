// ignore: deprecated_member_use // Keep compatibility with earlier Flutter 3.x SDKs.
import 'package:flutter/material.dart';

import '../data/destinations.dart';

class ProfileScreen extends StatelessWidget {
  final int count;

  const ProfileScreen({super.key, required this.count});

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.fromLTRB(18, 12, 18, 28),
    children: [
      Card(
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            children: [
              const CircleAvatar(
                radius: 42,
                backgroundColor: Color(0xFFE4F3F5),
                child: Icon(
                  Icons.person_rounded,
                  size: 42,
                  color: Color(0xFF0E6FB8),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                profile.fullName,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: const Color(0xFF0A3D62),
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Votre espace voyageur',
                style: TextStyle(color: Colors.blueGrey.shade600),
              ),
            ],
          ),
        ),
      ),
      const SizedBox(height: 16),
      Card(
        child: Column(
          children: [
            ListTile(
              leading: const Icon(Icons.email_outlined),
              title: const Text('Adresse e-mail'),
              subtitle: Text(profile.email),
            ),
            const Divider(height: 1, indent: 68),
            ListTile(
              leading: const Icon(Icons.location_city_outlined),
              title: const Text('Ville'),
              subtitle: Text(profile.city),
            ),
            const Divider(height: 1, indent: 68),
            ListTile(
              leading: const Icon(Icons.favorite_border_rounded),
              title: const Text('Destinations favorites'),
              trailing: CircleAvatar(
                radius: 16,
                backgroundColor: const Color(0xFFE4F3F5),
                child: Text(
                  '$count',
                  style: const TextStyle(
                    color: Color(0xFF0A3D62),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 16),
      Card(
        child: ListTile(
          leading: const Icon(Icons.info_outline_rounded),
          title: const Text('À propos de TravelGo'),
          subtitle: const Text(
            'Catalogue local de démonstration. Profil et tarifs fictifs.',
          ),
          isThreeLine: true,
        ),
      ),
    ],
  );
}
