// ignore: deprecated_member_use // Keep compatibility with earlier Flutter 3.x SDKs.
import 'package:flutter/material.dart';

import '../models/destination.dart';
import '../widgets/destination_card.dart';

class ExploreScreen extends StatefulWidget {
  final List<Destination> items;
  final void Function(Destination) open;
  final void Function(Destination) toggle;

  const ExploreScreen({
    super.key,
    required this.items,
    required this.open,
    required this.toggle,
  });

  @override
  State<ExploreScreen> createState() => _ExploreState();
}

class _ExploreState extends State<ExploreScreen> {
  final controller = TextEditingController();

  String query = '';
  int category = 0;
  int sort = 0;
  bool only = false;

  static const categories = ['Toutes', 'Internationales', 'Tunisie'];
  static const sortOptions = [
    'Ordre initial',
    'Meilleures notes',
    'Prix croissant',
  ];

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final q = query.trim().toLowerCase();
    final results = widget.items.where((destination) {
      final matchesQuery =
          destination.name.toLowerCase().contains(q) ||
          destination.country.toLowerCase().contains(q);
      final matchesCategory =
          category == 0 || destination.isTunisia == (category == 2);
      return matchesQuery &&
          matchesCategory &&
          (!only || destination.isFavorite);
    }).toList();

    if (sort == 1) {
      results.sort((a, b) => b.rating.compareTo(a.rating));
    } else if (sort == 2) {
      results.sort((a, b) => a.price.compareTo(b.price));
    }

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: controller,
                  onChanged: (value) => setState(() => query = value),
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    hintText: 'Ville, pays ou destination',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: query.isEmpty
                        ? null
                        : IconButton(
                            tooltip: 'Effacer la recherche',
                            onPressed: () {
                              controller.clear();
                              setState(() => query = '');
                            },
                            icon: const Icon(Icons.close),
                          ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  'Destination',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: const Color(0xFF0A3D62),
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                RadioGroup<int>(
                  groupValue: category,
                  onChanged: (value) {
                    if (value != null) setState(() => category = value);
                  },
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 0,
                    children: List.generate(categories.length, (index) {
                      return InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: () => setState(() => category = index),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Radio<int>(
                              value: index,
                              visualDensity: VisualDensity.compact,
                            ),
                            Text(categories[index]),
                          ],
                        ),
                      );
                    }),
                  ),
                ),
                CheckboxListTile(
                  value: only,
                  onChanged: (value) => setState(() => only = value ?? false),
                  title: const Text('Afficher uniquement mes favoris'),
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  controlAffinity: ListTileControlAffinity.leading,
                ),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${results.length} destination${results.length == 1 ? '' : 's'}',
                        style: TextStyle(color: Colors.blueGrey.shade700),
                      ),
                    ),
                    PopupMenuButton<int>(
                      tooltip: 'Trier les résultats',
                      initialValue: sort,
                      onSelected: (value) => setState(() => sort = value),
                      itemBuilder: (context) => List.generate(
                        sortOptions.length,
                        (index) => PopupMenuItem<int>(
                          value: index,
                          child: Text(sortOptions[index]),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 10,
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.tune, size: 18),
                            const SizedBox(width: 6),
                            Text(sortOptions[sort]),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        if (results.isEmpty)
          SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.travel_explore,
                      size: 48,
                      color: Colors.blueGrey.shade300,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Aucune destination trouvée',
                      style: TextStyle(
                        color: Color(0xFF0A3D62),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Modifiez votre recherche ou vos filtres.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.blueGrey.shade600),
                    ),
                  ],
                ),
              ),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(12, 4, 12, 24),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate((context, index) {
                final destination = results[index];
                return DestinationCard(
                  d: destination,
                  open: () => widget.open(destination),
                  toggle: () => widget.toggle(destination),
                );
              }, childCount: results.length),
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 340,
                mainAxisExtent: 252,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
            ),
          ),
      ],
    );
  }
}
