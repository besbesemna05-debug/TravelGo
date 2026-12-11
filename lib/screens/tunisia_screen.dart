// ignore: deprecated_member_use // Keep compatibility with earlier Flutter 3.x SDKs.
import 'package:flutter/material.dart';

import '../models/destination.dart';
import '../widgets/destination_card.dart';

class TunisiaScreen extends StatefulWidget {
  final List<Destination> items;
  final Future<void> Function(Destination) open;
  final void Function(Destination) toggle;

  const TunisiaScreen({
    super.key,
    required this.items,
    required this.open,
    required this.toggle,
  });

  @override
  State<TunisiaScreen> createState() => _TunisiaState();
}

class _TunisiaState extends State<TunisiaScreen> {
  @override
  Widget build(BuildContext context) {
    final destinations = widget.items
        .where((destination) => destination.isTunisia)
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Découvrir la Tunisie')),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 4, 18, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'De la Méditerranée au Sahara',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: const Color(0xFF0A3D62),
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${destinations.length} lieux à découvrir',
                    style: TextStyle(color: Colors.blueGrey.shade600),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 24),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate((context, index) {
                final destination = destinations[index];
                return DestinationCard(
                  d: destination,
                  open: () async {
                    await widget.open(destination);
                    if (mounted) setState(() {});
                  },
                  toggle: () {
                    widget.toggle(destination);
                    setState(() {});
                  },
                );
              }, childCount: destinations.length),
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 340,
                mainAxisExtent: 252,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
