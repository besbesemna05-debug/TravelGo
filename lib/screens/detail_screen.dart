// ignore: deprecated_member_use // Keep compatibility with earlier Flutter 3.x SDKs.
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/destination.dart';

class DestinationDetailScreen extends StatefulWidget {
  final Destination destination;
  final VoidCallback toggle;

  const DestinationDetailScreen({
    super.key,
    required this.destination,
    required this.toggle,
  });

  @override
  State<DestinationDetailScreen> createState() =>
      _DestinationDetailScreenState();
}

class _DestinationDetailScreenState extends State<DestinationDetailScreen> {
  Future<void> openMap() async {
    final uri = Uri.parse(widget.destination.mapsUrl);
    try {
      final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!opened && mounted) _showMapError();
    } catch (_) {
      if (mounted) _showMapError();
    }
  }

  void _showMapError() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Impossible d’ouvrir la carte.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final destination = widget.destination;

    return Scaffold(
      appBar: AppBar(
        title: Text(destination.name),
        actions: [
          IconButton(
            tooltip: destination.isFavorite
                ? 'Retirer des favoris'
                : 'Ajouter aux favoris',
            onPressed: () {
              widget.toggle();
              setState(() {});
            },
            icon: Icon(
              destination.isFavorite
                  ? Icons.favorite_rounded
                  : Icons.favorite_border_rounded,
              color: destination.isFavorite ? const Color(0xFFE24D68) : null,
            ),
          ),
          IconButton(
            tooltip: 'Partager cette destination',
            icon: const Icon(Icons.ios_share_rounded),
            onPressed: () => Share.share(destination.shareText),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final imageHeight = (constraints.maxWidth * 0.62)
              .clamp(230.0, 370.0)
              .toDouble();
          return SingleChildScrollView(
            child: Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 900),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(24),
                        child: SizedBox(
                          height: imageHeight,
                          width: double.infinity,
                          child: Image.asset(
                            destination.imagePath,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                const ColoredBox(
                                  color: Color(0xFFE9F1F6),
                                  child: Center(
                                    child: Icon(
                                      Icons.landscape_outlined,
                                      size: 56,
                                    ),
                                  ),
                                ),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(22, 22, 22, 32),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            destination.name,
                            style: Theme.of(context).textTheme.headlineMedium
                                ?.copyWith(
                                  color: const Color(0xFF0A3D62),
                                  fontWeight: FontWeight.w800,
                                ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              const Icon(
                                Icons.location_on_outlined,
                                size: 20,
                                color: Color(0xFF0E6FB8),
                              ),
                              const SizedBox(width: 5),
                              Text(
                                destination.country,
                                style: TextStyle(
                                  color: Colors.blueGrey.shade700,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Wrap(
                            spacing: 12,
                            runSpacing: 10,
                            children: [
                              _InfoPill(
                                icon: Icons.star_rounded,
                                label: '${destination.rating} / 5',
                                color: const Color(0xFFFFB020),
                              ),
                              _InfoPill(
                                icon: Icons.payments_outlined,
                                label:
                                    '${destination.price.toStringAsFixed(0)} DT',
                                color: const Color(0xFF0E6FB8),
                              ),
                            ],
                          ),
                          const SizedBox(height: 26),
                          Text(
                            'À propos de cette destination',
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(
                                  color: const Color(0xFF0A3D62),
                                  fontWeight: FontWeight.w800,
                                ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            destination.description,
                            style: TextStyle(
                              color: Colors.blueGrey.shade800,
                              fontSize: 16,
                              height: 1.55,
                            ),
                          ),
                          const SizedBox(height: 24),
                          SizedBox(
                            width: double.infinity,
                            child: FilledButton.icon(
                              onPressed: openMap,
                              icon: const Icon(Icons.map_outlined),
                              label: const Text('Voir sur Google Maps'),
                              style: FilledButton.styleFrom(
                                minimumSize: const Size.fromHeight(52),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          SizedBox(
                            width: double.infinity,
                            child: OutlinedButton.icon(
                              onPressed: () =>
                                  Share.share(destination.shareText),
                              icon: const Icon(Icons.ios_share_rounded),
                              label: const Text('Partager'),
                              style: OutlinedButton.styleFrom(
                                minimumSize: const Size.fromHeight(50),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Center(
                            child: TextButton.icon(
                              onPressed: () {
                                widget.toggle();
                                setState(() {});
                              },
                              icon: Icon(
                                destination.isFavorite
                                    ? Icons.favorite_rounded
                                    : Icons.favorite_border_rounded,
                              ),
                              label: Text(
                                destination.isFavorite
                                    ? 'Retirer des favoris'
                                    : 'Ajouter aux favoris',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _InfoPill extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _InfoPill({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.10),
      borderRadius: BorderRadius.circular(24),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
      ],
    ),
  );
}
