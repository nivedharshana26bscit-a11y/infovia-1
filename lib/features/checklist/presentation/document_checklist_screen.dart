import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../services/data/service_catalog.dart';

/// Unified interactive document checklist covering all four public categories.
class DocumentChecklistScreen extends StatefulWidget {
  const DocumentChecklistScreen({super.key});

  @override
  State<DocumentChecklistScreen> createState() =>
      _DocumentChecklistScreenState();
}

class _DocumentChecklistScreenState extends State<DocumentChecklistScreen> {
  final Map<String, Set<int>> _checkedByCategory = {};
  String _selectedCategory = 'All';

  int get _totalDocuments => ServiceCatalog.items.fold<int>(
        0,
        (sum, item) => sum + item.requiredDocuments.length,
      );

  int get _totalChecked => _checkedByCategory.values.fold<int>(
        0,
        (sum, set) => sum + set.length,
      );

  void _toggle(String serviceId, int index, bool checked) {
    setState(() {
      final set = _checkedByCategory.putIfAbsent(serviceId, () => <int>{});
      if (checked) {
        set.add(index);
      } else {
        set.remove(index);
      }
    });
  }

  void _resetAll() {
    setState(() => _checkedByCategory.clear());
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final total = _totalDocuments;
    final checked = _totalChecked;
    final overallProgress = total == 0 ? 0.0 : checked / total;

    final categories = ['All', for (final s in ServiceCatalog.items) s.title];
    final visibleServices = _selectedCategory == 'All'
        ? ServiceCatalog.items
        : ServiceCatalog.items
            .where((s) => s.title == _selectedCategory)
            .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Document Checklist'),
        actions: [
          if (checked > 0)
            TextButton.icon(
              onPressed: _resetAll,
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: const Text('Reset'),
            ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 880),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Overall Progress Card
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: AppColors.primary
                                      .withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(
                                  Icons.checklist_rounded,
                                  color: AppColors.primary,
                                  size: 22,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Overall Preparation',
                                      style: theme.textTheme.titleMedium,
                                    ),
                                    Text(
                                      '$checked of $total documents ready',
                                      style: theme.textTheme.bodyMedium,
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                '${(overallProgress * 100).round()}%',
                                style: theme.textTheme.titleLarge?.copyWith(
                                  color: AppColors.primary,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(999),
                            child: LinearProgressIndicator(
                              value: overallProgress,
                              minHeight: 8,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Category Filter Chips
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (final cat in categories) ...[
                          ChoiceChip(
                            label: Text(cat),
                            selected: _selectedCategory == cat,
                            onSelected: (_) {
                              setState(() => _selectedCategory = cat);
                            },
                          ),
                          const SizedBox(width: 8),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Category Checklist Cards
                  for (final service in visibleServices) ...[
                    _CategoryChecklistCard(
                      title: service.title,
                      category: service.category,
                      icon: service.icon,
                      color: service.color,
                      documents: service.requiredDocuments,
                      checkedIndices:
                          _checkedByCategory[service.id] ?? const <int>{},
                      onToggle: (index, value) {
                        _toggle(service.id, index, value);
                      },
                    ),
                    const SizedBox(height: 14),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoryChecklistCard extends StatelessWidget {
  const _CategoryChecklistCard({
    required this.title,
    required this.category,
    required this.icon,
    required this.color,
    required this.documents,
    required this.checkedIndices,
    required this.onToggle,
  });

  final String title;
  final String category;
  final IconData icon;
  final Color color;
  final List<String> documents;
  final Set<int> checkedIndices;
  final void Function(int index, bool value) onToggle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final readyCount = checkedIndices.length;
    final total = documents.length;

    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: color, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: theme.textTheme.titleSmall),
                      Text(
                        category,
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    '$readyCount/$total ready',
                    style: theme.textTheme.labelSmall?.copyWith(color: color),
                  ),
                ),
              ],
            ),
          ),
          const Divider(),
          for (var i = 0; i < documents.length; i++) ...[
            if (i > 0) const Divider(indent: 52),
            CheckboxListTile(
              value: checkedIndices.contains(i),
              activeColor: color,
              onChanged: (checked) => onToggle(i, checked ?? false),
              title: Text(
                documents[i],
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurface,
                  decoration: checkedIndices.contains(i)
                      ? TextDecoration.lineThrough
                      : null,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
