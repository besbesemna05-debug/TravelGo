// ignore: deprecated_member_use // Keep compatibility with earlier Flutter 3.x SDKs.
import 'package:flutter/material.dart';

import '../models/destination.dart';
import '../widgets/destination_card.dart';

class HomeScreen extends StatelessWidget {
  final List<Destination> items;
  final void Function(Destination) open;
  final void Function(Destination) toggle;
  final VoidCallback tunisia;

  const HomeScreen({
    super.key,
    required this.items,
    required this.open,
    required this.toggle,
    required this.tunisia,
  });

  @override
  Widget build(BuildContext context) {
    final popular = items
        .where((destination) => destination.isPopular)
        .toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      children: [
        Text(
          'Bienvenue, voyageur !',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            color: const Color(0xFF0A3D62),
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          'Votre prochaine aventure commence ici.',
          style: TextStyle(color: Colors.blueGrey.shade600, fontSize: 15),
        ),
        const SizedBox(height: 22),
        ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: InkWell(
            onTap: tunisia,
            child: Stack(
              alignment: Alignment.bottomLeft,
              children: [
                SizedBox(
                  height: 190,
                  width: double.infinity,
                  child: Image.asset(
                    'assets/images/7.png.jpeg',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        const ColoredBox(color: Color(0xFFCCE5EA)),
                  ),
                ),
                Container(
                  height: 190,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Color(0xCC082A45)],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'À l’honneur',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Découvrir la Tunisie',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Flexible(
                            child: Text(
                              'Explorer les destinations',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                          const SizedBox(width: 6),
                          const Icon(
                            Icons.arrow_forward_rounded,
                            size: 18,
                            color: Colors.white,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 26),
        Row(
          children: [
            Expanded(
              child: Text(
                'Destinations populaires',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: const Color(0xFF0A3D62),
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            Text(
              '${popular.length} lieux',
              style: TextStyle(color: Colors.blueGrey.shade600, fontSize: 13),
            ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 255,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: popular.length,
            separatorBuilder: (context, index) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final destination = popular[index];
              return SizedBox(
                width: 220,
                child: DestinationCard(
                  d: destination,
                  open: () => open(destination),
                  toggle: () => toggle(destination),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
