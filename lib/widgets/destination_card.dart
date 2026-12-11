// ignore: deprecated_member_use // Keep compatibility with earlier Flutter 3.x SDKs.
import 'package:flutter/material.dart';

import '../models/destination.dart';

class DestinationCard extends StatelessWidget {
  final Destination d;
  final VoidCallback open;
  final VoidCallback toggle;

  const DestinationCard({
    super.key,
    required this.d,
    required this.open,
    required this.toggle,
  });

  void _showPreview(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(d.name),
        content: Text(d.description),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Fermer'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Card(
    key: ValueKey('destination-${d.id}'),
    clipBehavior: Clip.antiAlias,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            InkWell(
              onTap: open,
              onDoubleTap: toggle,
              onLongPress: () => _showPreview(context),
              child: SizedBox(
                height: 142,
                width: double.infinity,
                child: Image.asset(
                  d.imagePath,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const ColoredBox(
                        color: Color(0xFFE9F1F6),
                        child: Center(
                          child: Icon(
                            Icons.landscape_outlined,
                            size: 36,
                            color: Color(0xFF7891A3),
                          ),
                        ),
                      ),
                ),
              ),
            ),
            if (d.isPopular)
              Positioned(
                left: 10,
                top: 10,
                child: IgnorePointer(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.94),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'À découvrir',
                      style: TextStyle(
                        color: Color(0xFF0A3D62),
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
            Positioned(
              top: 6,
              right: 6,
              child: Material(
                color: Colors.white,
                shape: const CircleBorder(),
                child: IconButton(
                  tooltip: d.isFavorite
                      ? 'Retirer des favoris'
                      : 'Ajouter aux favoris',
                  onPressed: toggle,
                  visualDensity: VisualDensity.compact,
                  icon: Icon(
                    d.isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: d.isFavorite
                        ? const Color(0xFFE24D68)
                        : const Color(0xFF456273),
                  ),
                ),
              ),
            ),
          ],
        ),
        Expanded(
          child: InkWell(
            onTap: open,
            onDoubleTap: toggle,
            onLongPress: () => _showPreview(context),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        d.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFF0A3D62),
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        d.country,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.blueGrey.shade600,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      const Icon(Icons.star, size: 16, color: Colors.amber),
                      const SizedBox(width: 3),
                      Text(
                        d.rating.toStringAsFixed(1),
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                      const Spacer(),
                      Flexible(
                        child: Text(
                          '${d.price.toStringAsFixed(0)} DT',
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Color(0xFF0E6FB8),
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
