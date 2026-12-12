import 'package:flutter/material.dart';

import '../models/catalog_item.dart';
import '../theme.dart';

/// Screen 2: Catalog (A1), restyled with theme values only.
class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  bool _showGrid = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catalog'),
        actions: [
          IconButton(
            tooltip: _showGrid ? 'Show as list' : 'Show as grid',
            icon: Icon(_showGrid ? Icons.view_list : Icons.grid_view),
            onPressed: () => setState(() => _showGrid = !_showGrid),
          ),
          const ThemeToggleButton(),
        ],
      ),
      body: SafeArea(
        child: _showGrid ? _buildGrid() : _buildList(),
      ),
    );
  }

  Widget _buildList() {
    final text = Theme.of(context).textTheme;
    return ListView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: sampleItems.length,
      itemBuilder: (context, index) {
        final item = sampleItems[index];
        return Card(
          child: ListTile(
            leading: CircleAvatar(child: Icon(item.icon)),
            title: Text(item.title),
            subtitle: Text(item.subtitle),
            trailing: Text(
              '${item.price.toStringAsFixed(2)} SAR',
              style: text.titleSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
        );
      },
    );
  }

  Widget _buildGrid() {
    return GridView.extent(
      maxCrossAxisExtent: 180,
      padding: const EdgeInsets.all(8),
      mainAxisSpacing: 8,
      crossAxisSpacing: 8,
      childAspectRatio: 0.9,
      children: sampleItems.map((item) => _GridTile(item: item)).toList(),
    );
  }
}

class _GridTile extends StatelessWidget {
  final CatalogItem item;

  const _GridTile({required this.item});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            // Expanded: the icon takes the height left after the texts,
            // so the tile never overflows its cell.
            Expanded(
              child: FittedBox(child: Icon(item.icon, color: colors.primary)),
            ),
            const SizedBox(height: 8),
            Text(item.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: text.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
            Text(item.subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: text.bodySmall?.copyWith(color: colors.onSurfaceVariant)),
            const SizedBox(height: 4),
            Text('${item.price.toStringAsFixed(2)} SAR', style: text.bodyMedium),
          ],
        ),
      ),
    );
  }
}
