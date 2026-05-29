import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/storage/preferences_repository.dart';
import '../models/tool_catalog.dart';
import '../models/tool_item.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  String query = '';
  String category = 'All';

  @override
  Widget build(BuildContext context) {
    final favorites = ref.watch(favoritesProvider);
    final recents = ref.watch(recentToolsProvider);
    final categories = ['All', ...{for (final tool in ToolCatalog.tools) tool.category}];
    final filtered = ToolCatalog.tools.where((tool) {
      final matchesCategory = category == 'All' || tool.category == category;
      final q = query.toLowerCase();
      final matchesQuery = q.isEmpty ||
          tool.name.toLowerCase().contains(q) ||
          tool.description.toLowerCase().contains(q) ||
          tool.category.toLowerCase().contains(q) ||
          tool.keywords.any((keyword) => keyword.contains(q));
      return matchesCategory && matchesQuery;
    }).toList();
    final favoriteTools = favorites.map(ToolCatalog.byId).toList();
    final recentTools = recents.map(ToolCatalog.byId).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appName),
        actions: [IconButton(onPressed: () => context.push(AppConstants.settingsRoute), icon: const Icon(Icons.settings))],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextField(
              decoration: const InputDecoration(prefixIcon: Icon(Icons.search), labelText: 'Search tools', border: OutlineInputBorder()),
              onChanged: (value) => setState(() => query = value),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: category,
              decoration: const InputDecoration(labelText: 'Category', border: OutlineInputBorder()),
              items: categories.map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(),
              onChanged: (value) => setState(() => category = value ?? 'All'),
            ),
            const SizedBox(height: 16),
            if (favoriteTools.isNotEmpty) ...[
              Text('Favorites', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              _ToolGrid(tools: favoriteTools, favorites: favorites, onOpen: _openTool, onToggleFavorite: _toggleFavorite),
              const SizedBox(height: 16),
            ],
            if (recentTools.isNotEmpty) ...[
              Text('Recently Used', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              _ToolGrid(tools: recentTools, favorites: favorites, onOpen: _openTool, onToggleFavorite: _toggleFavorite),
              const SizedBox(height: 16),
            ],
            Text('All Tools', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            _ToolGrid(tools: filtered, favorites: favorites, onOpen: _openTool, onToggleFavorite: _toggleFavorite),
          ],
        ),
      ),
    );
  }

  Future<void> _toggleFavorite(ToolItem tool) async {
    final current = [...ref.read(favoritesProvider)];
    current.contains(tool.id) ? current.remove(tool.id) : current.add(tool.id);
    ref.read(favoritesProvider.notifier).state = current;
    await ref.read(preferencesRepositoryProvider).setFavorites(current);
  }

  Future<void> _openTool(ToolItem tool) async {
    final current = [tool.id, ...ref.read(recentToolsProvider).where((id) => id != tool.id)].take(6).toList();
    ref.read(recentToolsProvider.notifier).state = current;
    await ref.read(preferencesRepositoryProvider).setRecentTools(current);
    if (mounted) context.push(tool.route);
  }
}

class _ToolGrid extends StatelessWidget {
  const _ToolGrid({required this.tools, required this.favorites, required this.onOpen, required this.onToggleFavorite});

  final List<ToolItem> tools;
  final List<String> favorites;
  final ValueChanged<ToolItem> onOpen;
  final ValueChanged<ToolItem> onToggleFavorite;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 900 ? 4 : constraints.maxWidth >= 600 ? 3 : 2;
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.9,
          ),
          itemCount: tools.length,
          itemBuilder: (context, index) {
            final tool = tools[index];
            final isFavorite = favorites.contains(tool.id);
            return Card(
              child: InkWell(
                onTap: () => onOpen(tool),
                borderRadius: BorderRadius.circular(12),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(IconData(tool.iconCodePoint, fontFamily: 'MaterialIcons')),
                          const Spacer(),
                          IconButton(
                            onPressed: () => onToggleFavorite(tool),
                            icon: Icon(isFavorite ? Icons.star : Icons.star_border),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(tool.name, style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 4),
                      Expanded(child: Text(tool.description, overflow: TextOverflow.fade)),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
