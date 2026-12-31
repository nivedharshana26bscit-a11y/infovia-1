import 'package:flutter/material.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive.dart';
import '../../../core/widgets/infovia_logo.dart';
import '../../../core/widgets/metric_card.dart';
import '../../auth/data/auth_service.dart';
import '../../auth/presentation/login_screen.dart';
import '../../checklist/presentation/document_checklist_screen.dart';
import '../../notifications/presentation/notifications_screen.dart';
import '../../profile/presentation/profile_screen.dart';
import '../../progress/data/progress_store.dart';
import '../../reference/data/bookmark_store.dart';
import '../../reference/presentation/reference_screen.dart';
import '../../services/data/service_catalog.dart';
import '../../services/domain/service_item.dart';
import '../../services/presentation/health_scheme_screen.dart';
import '../../services/presentation/identity_document_screen.dart';
import '../../services/presentation/residence_certificate_screen.dart';
import '../../services/presentation/service_detail_screen.dart';
import '../../services/presentation/student_service_screen.dart';

/// Responsive main shell for Infovia with Home, Topics, Quiz, and Reference.
class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.authService,
    required this.themeMode,
    required this.onThemeModeChanged,
  });

  final AuthService authService;
  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeModeChanged;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  static const _destinations = [
    _NavDestination(
      label: 'Home',
      icon: Icons.home_outlined,
      selectedIcon: Icons.home_rounded,
    ),
    _NavDestination(
      label: 'Topics',
      icon: Icons.menu_book_outlined,
      selectedIcon: Icons.menu_book_rounded,
    ),
    _NavDestination(
      label: 'Quiz',
      icon: Icons.quiz_outlined,
      selectedIcon: Icons.quiz_rounded,
    ),
    _NavDestination(
      label: 'Reference',
      icon: Icons.library_books_outlined,
      selectedIcon: Icons.library_books_rounded,
    ),
  ];

  void _onDestinationSelected(int index) {
    setState(() => _selectedIndex = index);
  }

  void _openNotifications() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const NotificationsScreen(),
      ),
    );
  }

  void _openSettingsSheet() {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (_) => _SettingsSheet(
        authService: widget.authService,
        themeMode: widget.themeMode,
        onThemeModeChanged: widget.onThemeModeChanged,
      ),
    );
  }

  void _toggleTheme() {
    final next = Theme.of(context).brightness == Brightness.dark
        ? ThemeMode.light
        : ThemeMode.dark;
    widget.onThemeModeChanged(next);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = Responsive.isWide(constraints.maxWidth);
        final isExtended = Responsive.isExtended(constraints.maxWidth);

        final page = switch (_selectedIndex) {
          0 => _OverviewTab(
              userName: widget.authService.currentUser?.name ?? 'User',
              onTopicsTap: () => _onDestinationSelected(1),
              onQuizTap: () => _onDestinationSelected(2),
              onReferenceTap: () => _onDestinationSelected(3),
              onToggleTheme: _toggleTheme,
            ),
          1 => const _TopicsTab(),
          2 => const _QuizTab(),
          _ => const ReferenceScreen(),
        };

        if (isWide) {
          return Scaffold(
            body: Row(
              children: [
                NavigationRail(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: _onDestinationSelected,
                  extended: isExtended,
                  leading: Padding(
                    padding: const EdgeInsets.fromLTRB(12, 16, 12, 24),
                    child: InfoviaLogo(showWordmark: isExtended),
                  ),
                  trailing: Expanded(
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              tooltip: 'Notifications',
                              onPressed: _openNotifications,
                              icon: const Icon(Icons.notifications_outlined),
                            ),
                            IconButton(
                              tooltip: 'Settings',
                              onPressed: _openSettingsSheet,
                              icon: const Icon(Icons.settings_outlined),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  destinations: [
                    for (final item in _destinations)
                      NavigationRailDestination(
                        icon: Icon(item.icon),
                        selectedIcon: Icon(item.selectedIcon),
                        label: Text(item.label),
                      ),
                  ],
                ),
                const VerticalDivider(),
                Expanded(
                  child: SafeArea(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 220),
                      child: KeyedSubtree(
                        key: ValueKey(_selectedIndex),
                        child: page,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        }

        return Scaffold(
          appBar: AppBar(
            title: const InfoviaLogo(),
            actions: [
              IconButton(
                tooltip: 'Notifications',
                onPressed: _openNotifications,
                icon: const Icon(Icons.notifications_outlined),
              ),
              IconButton(
                tooltip: 'Toggle theme',
                onPressed: _toggleTheme,
                icon: Icon(
                  Theme.of(context).brightness == Brightness.dark
                      ? Icons.light_mode_outlined
                      : Icons.dark_mode_outlined,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: IconButton(
                  tooltip: 'Settings',
                  onPressed: _openSettingsSheet,
                  icon: const Icon(Icons.settings_outlined),
                ),
              ),
            ],
          ),
          body: SafeArea(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 220),
              child: KeyedSubtree(
                key: ValueKey(_selectedIndex),
                child: page,
              ),
            ),
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: _selectedIndex,
            onDestinationSelected: _onDestinationSelected,
            destinations: [
              for (final item in _destinations)
                NavigationDestination(
                  icon: Icon(item.icon),
                  selectedIcon: Icon(item.selectedIcon),
                  label: item.label,
                ),
            ],
          ),
        );
      },
    );
  }
}

class _NavDestination {
  const _NavDestination({
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
}

class _OverviewTab extends StatefulWidget {
  const _OverviewTab({
    required this.userName,
    required this.onTopicsTap,
    required this.onQuizTap,
    required this.onReferenceTap,
    required this.onToggleTheme,
  });

  final String userName;
  final VoidCallback onTopicsTap;
  final VoidCallback onQuizTap;
  final VoidCallback onReferenceTap;
  final VoidCallback onToggleTheme;

  @override
  State<_OverviewTab> createState() => _OverviewTabState();
}

class _OverviewTabState extends State<_OverviewTab> {
  final _searchController = TextEditingController();
  String _searchQuery = '';

  static const _featuredItems = [
    _FeaturedInfo(
      title: 'Smart Workspace',
      category: 'Featured',
      summary:
          'Organize projects, insights, and resources from a single unified dashboard.',
      icon: Icons.workspaces_outline,
      color: AppColors.primary,
    ),
    _FeaturedInfo(
      title: 'Real-Time Clarity',
      category: 'Insights',
      summary:
          'Track key metrics and trends cleanly with high-contrast visual cards.',
      icon: Icons.insights_rounded,
      color: AppColors.secondary,
    ),
    _FeaturedInfo(
      title: 'Adaptive Design',
      category: 'Interface',
      summary:
          'Consistent colors, typography, and icons tailored for mobile and desktop.',
      icon: Icons.view_quilt_outlined,
      color: AppColors.accent,
    ),
    _FeaturedInfo(
      title: 'Secure Access',
      category: 'Security',
      summary:
          'Protected account flow with form validation and salted password hashing.',
      icon: Icons.shield_outlined,
      color: AppColors.violet,
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showDetailSheet(BuildContext context, _FeaturedInfo item) {
    final theme = Theme.of(context);
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: item.color.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(item.icon, color: item.color, size: 22),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.title, style: theme.textTheme.titleMedium),
                        Text(item.category, style: theme.textTheme.labelSmall),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(item.summary, style: theme.textTheme.bodyLarge),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Got it'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final query = _searchQuery.trim().toLowerCase();
    final filteredServices = ServiceCatalog.items.where((item) {
      if (query.isEmpty) return true;
      return item.title.toLowerCase().contains(query) ||
          item.category.toLowerCase().contains(query) ||
          item.summary.toLowerCase().contains(query) ||
          item.eligibility.toLowerCase().contains(query) ||
          item.basicQualification.toLowerCase().contains(query) ||
          item.realWorldExample.toLowerCase().contains(query) ||
          item.keywords.any((k) => k.toLowerCase().contains(query)) ||
          item.requiredDocuments.any((d) => d.toLowerCase().contains(query)) ||
          item.steps.any((s) => s.toLowerCase().contains(query));
    }).toList();
    final filteredFeatured = _featuredItems.where((item) {
      if (query.isEmpty) return true;
      return item.title.toLowerCase().contains(query) ||
          item.category.toLowerCase().contains(query) ||
          item.summary.toLowerCase().contains(query);
    }).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1080),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _HeroBanner(
                userName: widget.userName,
                onTopicsTap: widget.onTopicsTap,
                onQuizTap: widget.onQuizTap,
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _searchController,
                onChanged: (value) => setState(() => _searchQuery = value),
                decoration: InputDecoration(
                  hintText: 'Search featured information...',
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: _searchQuery.isNotEmpty
                      ? IconButton(
                          tooltip: 'Clear search',
                          icon: const Icon(Icons.close_rounded),
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _searchQuery = '');
                          },
                        )
                      : null,
                ),
              ),
              const SizedBox(height: 22),
              Text('Quick Navigation', style: theme.textTheme.titleMedium),
              const SizedBox(height: 10),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  ActionChip(
                    avatar: const Icon(Icons.menu_book_outlined, size: 18),
                    label: const Text('Topics'),
                    onPressed: widget.onTopicsTap,
                  ),
                  ActionChip(
                    avatar: const Icon(Icons.quiz_outlined, size: 18),
                    label: const Text('Quiz'),
                    onPressed: widget.onQuizTap,
                  ),
                  ActionChip(
                    avatar: const Icon(Icons.checklist_rounded, size: 18),
                    label: const Text('Checklist'),
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const DocumentChecklistScreen(),
                        ),
                      );
                    },
                  ),
                  ActionChip(
                    avatar: const Icon(Icons.library_books_outlined, size: 18),
                    label: const Text('Reference'),
                    onPressed: widget.onReferenceTap,
                  ),
                  ActionChip(
                    avatar: Icon(
                      theme.brightness == Brightness.dark
                          ? Icons.light_mode_outlined
                          : Icons.dark_mode_outlined,
                      size: 18,
                    ),
                    label: Text(
                      theme.brightness == Brightness.dark
                          ? 'Light Mode'
                          : 'Dark Mode',
                    ),
                    onPressed: widget.onToggleTheme,
                  ),
                ],
              ),
              const SizedBox(height: 22),
              const _ProgressTrackerCard(),
              const SizedBox(height: 26),
              Text('Essential Services', style: theme.textTheme.titleMedium),
              const SizedBox(height: 10),
              if (filteredServices.isEmpty)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Center(
                      child: Text(
                        'No services match "$_searchQuery".',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                  ),
                )
              else
                LayoutBuilder(
                  builder: (context, constraints) {
                    final columns = constraints.maxWidth >= 900
                        ? 4
                        : constraints.maxWidth >= 560
                            ? 2
                            : 1;
                    const spacing = 12.0;
                    final width =
                        (constraints.maxWidth - spacing * (columns - 1)) /
                            columns;

                    return Wrap(
                      spacing: spacing,
                      runSpacing: spacing,
                      children: [
                        for (final service in filteredServices)
                          SizedBox(
                            width: width,
                            child: _ServiceCard(service: service),
                          ),
                      ],
                    );
                  },
                ),
              const SizedBox(height: 26),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Featured Information',
                      style: theme.textTheme.titleMedium,
                    ),
                  ),
                  TextButton(
                    onPressed: widget.onTopicsTap,
                    child: const Text('See all'),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              if (filteredFeatured.isEmpty)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Center(
                      child: Text(
                        'No featured information matches "$_searchQuery".',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                  ),
                )
              else
                LayoutBuilder(
                  builder: (context, constraints) {
                    final columns = constraints.maxWidth >= 820 ? 2 : 1;
                    const spacing = 12.0;
                    final width =
                        (constraints.maxWidth - spacing * (columns - 1)) /
                            columns;

                    return Wrap(
                      spacing: spacing,
                      runSpacing: spacing,
                      children: [
                        for (final item in filteredFeatured)
                          SizedBox(
                            width: width,
                            child: Card(
                              clipBehavior: Clip.antiAlias,
                              child: InkWell(
                                onTap: () => _showDetailSheet(context, item),
                                child: Padding(
                                  padding: const EdgeInsets.all(18),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(11),
                                        decoration: BoxDecoration(
                                          color: item.color
                                              .withValues(alpha: 0.12),
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                        child: Icon(
                                          item.icon,
                                          color: item.color,
                                          size: 22,
                                        ),
                                      ),
                                      const SizedBox(width: 14),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              item.category.toUpperCase(),
                                              style: theme.textTheme.labelSmall
                                                  ?.copyWith(color: item.color),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              item.title,
                                              style: theme.textTheme.titleSmall,
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              item.summary,
                                              style: theme.textTheme.bodyMedium,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    );
                  },
                ),
              const SizedBox(height: 28),
              Text('Workspace Summary', style: theme.textTheme.titleMedium),
              const SizedBox(height: 12),
              LayoutBuilder(
                builder: (context, constraints) {
                  final columns = constraints.maxWidth >= 900
                      ? 4
                      : constraints.maxWidth >= 560
                          ? 2
                          : 1;
                  const spacing = 12.0;
                  final itemWidth =
                      (constraints.maxWidth - spacing * (columns - 1)) /
                          columns;

                  final cards = const [
                    MetricCard(
                      icon: Icons.menu_book_outlined,
                      label: 'Topics Available',
                      value: '06',
                      accentColor: AppColors.primary,
                      trendLabel: 'Ready',
                    ),
                    MetricCard(
                      icon: Icons.quiz_outlined,
                      label: 'Quiz Questions',
                      value: '04',
                      accentColor: AppColors.secondary,
                      trendLabel: 'Interactive',
                    ),
                    MetricCard(
                      icon: Icons.library_books_outlined,
                      label: 'Reference Guides',
                      value: '04',
                      accentColor: AppColors.success,
                      trendLabel: 'Updated',
                    ),
                    MetricCard(
                      icon: Icons.devices_rounded,
                      label: 'Breakpoints',
                      value: '3',
                      accentColor: AppColors.violet,
                      trendLabel: 'Adaptive',
                    ),
                  ];

                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: [
                      for (final card in cards)
                        SizedBox(width: itemWidth, child: card),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProgressTrackerCard extends StatelessWidget {
  const _ProgressTrackerCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListenableBuilder(
      listenable: ProgressStore.instance,
      builder: (context, _) {
        final store = ProgressStore.instance;
        final total = ServiceCatalog.items.length;
        final completed = ServiceCatalog.items
            .where((s) => store.isCompleted(s.id))
            .length;
        final viewed = ServiceCatalog.items
            .where((s) => store.isViewed(s.id))
            .length;
        final progress = total == 0 ? 0.0 : completed / total;

        return Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.track_changes_rounded,
                      color: AppColors.primary,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Your Progress',
                        style: theme.textTheme.titleSmall,
                      ),
                    ),
                    Text(
                      '$viewed viewed • $completed/$total completed',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 7,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final service in ServiceCatalog.items)
                      FilterChip(
                        avatar: Icon(
                          store.isCompleted(service.id)
                              ? Icons.check_circle_rounded
                              : store.isViewed(service.id)
                                  ? Icons.visibility_outlined
                                  : service.icon,
                          size: 16,
                          color: service.color,
                        ),
                        label: Text(service.title),
                        selected: store.isCompleted(service.id),
                        onSelected: (_) => store.toggleCompleted(service.id),
                      ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ServiceCard extends StatelessWidget {
  const _ServiceCard({required this.service});

  final ServiceItem service;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          ProgressStore.instance.markViewed(service.id);
          final Widget destination = switch (service.id) {
            'identity-document' => const IdentityDocumentScreen(),
            'residence-certificate' => const ResidenceCertificateScreen(),
            'student-service' => const StudentServiceScreen(),
            'health-scheme' => const HealthSchemeScreen(),
            _ => ServiceDetailScreen(service: service),
          };
          Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => destination),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(11),
                    decoration: BoxDecoration(
                      color: service.color.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: Icon(service.icon, color: service.color, size: 24),
                  ),
                  const Spacer(),
                  ListenableBuilder(
                    listenable: BookmarkStore.instance,
                    builder: (context, _) {
                      final isSaved = BookmarkStore.instance.isSaved(service.id);
                      return IconButton(
                        tooltip: isSaved ? 'Remove bookmark' : 'Bookmark card',
                        visualDensity: VisualDensity.compact,
                        onPressed: () {
                          BookmarkStore.instance.toggle(service.id);
                        },
                        icon: Icon(
                          isSaved
                              ? Icons.bookmark_rounded
                              : Icons.bookmark_border_rounded,
                          size: 20,
                          color: isSaved
                              ? service.color
                              : theme.colorScheme.onSurfaceVariant,
                        ),
                      );
                    },
                  ),
                  Icon(
                    Icons.arrow_forward_rounded,
                    size: 18,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                service.category.toUpperCase(),
                style: theme.textTheme.labelSmall?.copyWith(
                  color: service.color,
                ),
              ),
              const SizedBox(height: 4),
              Text(service.title, style: theme.textTheme.titleSmall),
              const SizedBox(height: 6),
              Text(
                service.summary,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 12),
              const Divider(),
              const SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.verified_user_outlined,
                    size: 15,
                    color: service.color,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      'Eligibility: ${service.eligibility}',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.assignment_turned_in_outlined,
                    size: 15,
                    color: service.color,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      'Qualification: ${service.basicQualification}',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                'APPLICATION STEPS',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: service.color,
                ),
              ),
              const SizedBox(height: 6),
              for (var i = 0; i < service.steps.length; i++) ...[
                if (i > 0) const SizedBox(height: 4),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 18,
                      height: 18,
                      alignment: Alignment.center,
                      margin: const EdgeInsets.only(top: 1),
                      decoration: BoxDecoration(
                        color: service.color.withValues(alpha: 0.14),
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '${i + 1}',
                        style: theme.textTheme.labelSmall?.copyWith(
                          fontSize: 10,
                          color: service.color,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        service.steps[i],
                        style: theme.textTheme.bodySmall,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _FeaturedInfo {
  const _FeaturedInfo({
    required this.title,
    required this.category,
    required this.summary,
    required this.icon,
    required this.color,
  });

  final String title;
  final String category;
  final String summary;
  final IconData icon;
  final Color color;
}

class _HeroBanner extends StatelessWidget {
  const _HeroBanner({
    required this.userName,
    required this.onTopicsTap,
    required this.onQuizTap,
  });

  final String userName;
  final VoidCallback onTopicsTap;
  final VoidCallback onQuizTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        gradient: AppColors.heroGradient,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              'INFOVIA v${AppConstants.appVersion}',
              style: theme.textTheme.labelSmall?.copyWith(color: Colors.white),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'Welcome, $userName',
            style: theme.textTheme.displaySmall?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 8),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Text(
              AppConstants.appTagline,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: Colors.white.withValues(alpha: 0.9),
              ),
            ),
          ),
          const SizedBox(height: 22),
          Wrap(
            spacing: 12,
            runSpacing: 10,
            children: [
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: AppColors.primaryDark,
                ),
                onPressed: onTopicsTap,
                icon: const Icon(Icons.menu_book_rounded, size: 18),
                label: const Text('Browse Topics'),
              ),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: BorderSide(color: Colors.white.withValues(alpha: 0.45)),
                ),
                onPressed: onQuizTap,
                icon: const Icon(Icons.quiz_rounded, size: 18),
                label: const Text('Take a Quiz'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TopicsTab extends StatefulWidget {
  const _TopicsTab();

  @override
  State<_TopicsTab> createState() => _TopicsTabState();
}

class _TopicsTabState extends State<_TopicsTab> {
  String _query = '';
  String _category = 'All';

  static const _categories = ['All', 'Design', 'Core', 'Security'];

  static const _topics = [
    _TopicData(
      title: 'Color Palette & Contrast',
      category: 'Design',
      description: 'Consistent primary, secondary, and semantic tokens.',
      lessons: 4,
      icon: Icons.color_lens_outlined,
      color: AppColors.primary,
    ),
    _TopicData(
      title: 'Typography Scale',
      category: 'Design',
      description: 'Clear visual hierarchy from display headings to labels.',
      lessons: 3,
      icon: Icons.text_format_rounded,
      color: AppColors.secondary,
    ),
    _TopicData(
      title: 'Adaptive Navigation',
      category: 'Core',
      description: 'Bottom bar on mobile and navigation rail on desktop.',
      lessons: 5,
      icon: Icons.view_quilt_outlined,
      color: AppColors.accent,
    ),
    _TopicData(
      title: 'Theme Controller',
      category: 'Core',
      description: 'Instant switching between light, dark, and system themes.',
      lessons: 2,
      icon: Icons.brightness_6_outlined,
      color: AppColors.violet,
    ),
    _TopicData(
      title: 'Form Validation',
      category: 'Security',
      description: 'Email, password strength, and confirmation checks.',
      lessons: 4,
      icon: Icons.verified_user_outlined,
      color: AppColors.success,
    ),
    _TopicData(
      title: 'Salted Password Hashing',
      category: 'Security',
      description: 'Never store plaintext passwords inside local services.',
      lessons: 3,
      icon: Icons.lock_outline_rounded,
      color: AppColors.warning,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final filtered = _topics.where((t) {
      final matchesCategory = _category == 'All' || t.category == _category;
      final q = _query.trim().toLowerCase();
      final matchesQuery = q.isEmpty ||
          t.title.toLowerCase().contains(q) ||
          t.description.toLowerCase().contains(q);
      return matchesCategory && matchesQuery;
    }).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1080),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Topics', style: theme.textTheme.headlineMedium),
              const SizedBox(height: 6),
              Text(
                'Structured learning modules built for Infovia.',
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 18),
              TextField(
                onChanged: (value) => setState(() => _query = value),
                decoration: const InputDecoration(
                  hintText: 'Search topics...',
                  prefixIcon: Icon(Icons.search_rounded),
                ),
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final cat in _categories)
                    ChoiceChip(
                      label: Text(cat),
                      selected: _category == cat,
                      onSelected: (_) => setState(() => _category = cat),
                    ),
                ],
              ),
              const SizedBox(height: 20),
              if (filtered.isEmpty)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Center(
                      child: Text(
                        'No topics match your search.',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                  ),
                )
              else
                LayoutBuilder(
                  builder: (context, constraints) {
                    final columns = constraints.maxWidth >= 860
                        ? 3
                        : constraints.maxWidth >= 560
                            ? 2
                            : 1;
                    const spacing = 12.0;
                    final width =
                        (constraints.maxWidth - spacing * (columns - 1)) /
                            columns;

                    return Wrap(
                      spacing: spacing,
                      runSpacing: spacing,
                      children: [
                        for (final topic in filtered)
                          SizedBox(
                            width: width,
                            child: Card(
                              child: Padding(
                                padding: const EdgeInsets.all(18),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.all(9),
                                          decoration: BoxDecoration(
                                            color: topic.color
                                                .withValues(alpha: 0.12),
                                            borderRadius:
                                                BorderRadius.circular(11),
                                          ),
                                          child: Icon(
                                            topic.icon,
                                            color: topic.color,
                                            size: 20,
                                          ),
                                        ),
                                        const Spacer(),
                                        Text(
                                          '${topic.lessons} lessons',
                                          style: theme.textTheme.labelSmall,
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 14),
                                    Text(
                                      topic.title,
                                      style: theme.textTheme.titleSmall,
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      topic.description,
                                      style: theme.textTheme.bodyMedium,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                      ],
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TopicData {
  const _TopicData({
    required this.title,
    required this.category,
    required this.description,
    required this.lessons,
    required this.icon,
    required this.color,
  });

  final String title;
  final String category;
  final String description;
  final int lessons;
  final IconData icon;
  final Color color;
}

class _QuizTab extends StatefulWidget {
  const _QuizTab();

  @override
  State<_QuizTab> createState() => _QuizTabState();
}

class _QuizTabState extends State<_QuizTab> {
  static const _categories = [
    'All',
    'Identity Document',
    'Residence Certificate',
    'Student Service',
    'Health Scheme',
  ];

  static const _allQuestions = [
    _QuizQuestion(
      category: 'Identity Document',
      question: 'Which document is commonly accepted as proof of date of birth?',
      options: [
        'Birth certificate or school record',
        'Shopping receipt',
        'Bus ticket',
        'Library pass',
      ],
      correctIndex: 0,
      explanation:
          'Official birth certificates, passports, or school records verify date of birth.',
    ),
    _QuizQuestion(
      category: 'Identity Document',
      question: 'What is the main purpose of an Identity Document?',
      options: [
        'Only for library access',
        'Primary official proof of identity for public & banking services',
        'Only for utility billing',
        'Replacing academic marksheets',
      ],
      correctIndex: 1,
      explanation:
          'It serves as trusted identity proof across banks, public portals, and schemes.',
    ),
    _QuizQuestion(
      category: 'Residence Certificate',
      question: 'Who is eligible for a Residence Certificate?',
      options: [
        'Short-term tourists',
        'Individuals living continuously at the stated address',
        'Anyone visiting for a weekend',
        'Only business travelers',
      ],
      correctIndex: 1,
      explanation:
          'Continuous local stay with valid address proof is required.',
    ),
    _QuizQuestion(
      category: 'Residence Certificate',
      question: 'Which record verifies address for a Residence Certificate?',
      options: [
        'Movie ticket',
        'Electricity, water, or gas utility bill',
        'Gym membership card',
        'Coupon booklet',
      ],
      correctIndex: 1,
      explanation:
          'Recent utility bills, lease agreements, or tax receipts prove residential address.',
    ),
    _QuizQuestion(
      category: 'Student Service',
      question: 'Which document confirms active student enrollment?',
      options: [
        'Valid student ID card or bonafide letter',
        'Grocery invoice',
        'Boarding pass',
        'Warranty card',
      ],
      correctIndex: 0,
      explanation:
          'A student ID or bonafide enrollment letter verifies active institution status.',
    ),
    _QuizQuestion(
      category: 'Student Service',
      question: 'Why is a bank passbook front page often requested for scholarships?',
      options: [
        'For printing photos',
        'For direct benefit transfer of aid',
        'For library fines',
        'For attendance tracking',
      ],
      correctIndex: 1,
      explanation:
          'Scholarship disbursements are typically transferred directly to the student bank account.',
    ),
    _QuizQuestion(
      category: 'Health Scheme',
      question: 'What key benefit do empaneled hospitals provide under a Health Scheme?',
      options: [
        'Free travel tickets',
        'Cashless covered hospitalization',
        'Utility bill discounts',
        'Exam fee waivers',
      ],
      correctIndex: 1,
      explanation:
          'Eligible beneficiaries can present their health e-card for covered cashless care.',
    ),
    _QuizQuestion(
      category: 'Health Scheme',
      question: 'Why is an active mobile number needed during Health Scheme enrollment?',
      options: [
        'For OTP verification and e-card notifications',
        'For social media updates',
        'For retail discounts',
        'For weather alerts',
      ],
      correctIndex: 0,
      explanation:
          'An active mobile number is used for OTP checks and approval SMS updates.',
    ),
  ];

  String _selectedCategory = 'All';
  int _currentIndex = 0;
  int _score = 0;
  int? _selectedOption;
  bool _completed = false;
  final Map<int, int> _answers = {};

  List<_QuizQuestion> get _questions {
    if (_selectedCategory == 'All') return _allQuestions;
    return _allQuestions
        .where((q) => q.category == _selectedCategory)
        .toList();
  }

  void _changeCategory(String category) {
    if (_selectedCategory == category) return;
    setState(() {
      _selectedCategory = category;
      _currentIndex = 0;
      _score = 0;
      _selectedOption = null;
      _completed = false;
      _answers.clear();
    });
  }

  void _selectOption(int index) {
    if (_selectedOption != null) return;
    setState(() {
      _selectedOption = index;
      _answers[_currentIndex] = index;
      if (index == _questions[_currentIndex].correctIndex) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentIndex + 1 >= _questions.length) {
      setState(() => _completed = true);
    } else {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
      });
    }
  }

  void _restart() {
    setState(() {
      _currentIndex = 0;
      _score = 0;
      _selectedOption = null;
      _completed = false;
      _answers.clear();
    });
  }

  String _resultLabel(int percentage) {
    if (percentage >= 80) return 'Excellent!';
    if (percentage >= 50) return 'Good job!';
    return 'Keep practicing!';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final questions = _questions;
    final current = questions[_currentIndex];
    final percentage = ((_score / questions.length) * 100).round();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Quick Quiz', style: theme.textTheme.headlineMedium),
              const SizedBox(height: 6),
              Text(
                'Practice multiple-choice questions across all four public service categories.',
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (final cat in _categories) ...[
                      ChoiceChip(
                        label: Text(cat),
                        selected: _selectedCategory == cat,
                        onSelected: (_) => _changeCategory(cat),
                      ),
                      const SizedBox(width: 8),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 20),
              if (_completed) ...[
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(28),
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: (percentage >= 50
                                    ? AppColors.success
                                    : AppColors.warning)
                                .withValues(alpha: 0.12),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.emoji_events_outlined,
                            color: percentage >= 50
                                ? AppColors.success
                                : AppColors.warning,
                            size: 40,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          _resultLabel(percentage),
                          style: theme.textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'You scored $_score out of ${questions.length} ($percentage%).',
                          style: theme.textTheme.bodyLarge,
                        ),
                        const SizedBox(height: 22),
                        FilledButton.icon(
                          onPressed: _restart,
                          icon: const Icon(Icons.replay_rounded),
                          label: const Text('Retry Quiz'),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text('Answer Review', style: theme.textTheme.titleMedium),
                const SizedBox(height: 10),
                for (var i = 0; i < questions.length; i++) ...[
                  () {
                    final q = questions[i];
                    final chosen = _answers[i];
                    final isCorrect = chosen == q.correctIndex;
                    final statusColor =
                        isCorrect ? AppColors.success : AppColors.error;
                    return Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  isCorrect
                                      ? Icons.check_circle_outline_rounded
                                      : Icons.cancel_outlined,
                                  color: statusColor,
                                  size: 20,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    '${i + 1}. ${q.question}',
                                    style: theme.textTheme.titleSmall,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            if (!isCorrect && chosen != null)
                              Text(
                                'Your answer: ${q.options[chosen]}',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: AppColors.error,
                                ),
                              ),
                            Text(
                              'Correct answer: ${q.options[q.correctIndex]}',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: AppColors.success,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              q.explanation,
                              style: theme.textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    );
                  }(),
                  const SizedBox(height: 10),
                ],
              ] else ...[
                LinearProgressIndicator(
                  value: (_currentIndex + 1) / questions.length,
                  borderRadius: BorderRadius.circular(999),
                  minHeight: 6,
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Question ${_currentIndex + 1} of ${questions.length}',
                        style: theme.textTheme.labelMedium,
                      ),
                    ),
                    Text(
                      'Score: $_score/${questions.length}',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      current.category,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(22),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          current.question,
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(height: 18),
                        for (var i = 0; i < current.options.length; i++) ...[
                          if (i > 0) const SizedBox(height: 10),
                          _OptionTile(
                            label: current.options[i],
                            isSelected: _selectedOption == i,
                            isCorrect: i == current.correctIndex,
                            showResult: _selectedOption != null,
                            onTap: () => _selectOption(i),
                          ),
                        ],
                        if (_selectedOption != null) ...[
                          const SizedBox(height: 14),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withValues(alpha: 0.08),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              current.explanation,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurface,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          FilledButton(
                            onPressed: _nextQuestion,
                            child: Text(
                              _currentIndex + 1 >= questions.length
                                  ? 'View Score'
                                  : 'Next Question',
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _QuizQuestion {
  const _QuizQuestion({
    required this.category,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String category;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.label,
    required this.isSelected,
    required this.isCorrect,
    required this.showResult,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final bool isCorrect;
  final bool showResult;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    Color? borderColor;
    Color? bgColor;
    IconData? icon;

    if (showResult && isCorrect) {
      borderColor = AppColors.success;
      bgColor = AppColors.success.withValues(alpha: 0.1);
      icon = Icons.check_circle_outline_rounded;
    } else if (showResult && isSelected && !isCorrect) {
      borderColor = AppColors.error;
      bgColor = AppColors.error.withValues(alpha: 0.1);
      icon = Icons.cancel_outlined;
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: borderColor ?? theme.dividerTheme.color ?? Colors.grey,
            width: borderColor != null ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Expanded(child: Text(label, style: theme.textTheme.bodyLarge)),
            if (icon != null)
              Icon(icon, color: borderColor, size: 20),
          ],
        ),
      ),
    );
  }
}

class _ReferenceTab extends StatelessWidget {
  const _ReferenceTab();

  static const _items = [
    _ReferenceItem(
      title: 'Layout Breakpoints',
      tag: 'UI Guide',
      content: 'Mobile < 800px (Bottom Bar) • Tablet 800–1099px (Rail) • Desktop ≥ 1100px (Extended Rail)',
      icon: Icons.devices_outlined,
      color: AppColors.primary,
    ),
    _ReferenceItem(
      title: 'Brand Color Tokens',
      tag: 'Design',
      content: 'Primary #2563EB • Secondary #0EA5E9 • Accent #14B8A6 • Success #10B981',
      icon: Icons.palette_outlined,
      color: AppColors.secondary,
    ),
    _ReferenceItem(
      title: 'Demo Credentials',
      tag: 'Auth',
      content: 'Email: demo@infovia.app • Password: Infovia@123',
      icon: Icons.key_outlined,
      color: AppColors.accent,
    ),
    _ReferenceItem(
      title: 'Verification Commands',
      tag: 'CLI',
      content: 'flutter analyze lib test • flutter test',
      icon: Icons.terminal_rounded,
      color: AppColors.violet,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1080),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Reference', style: theme.textTheme.headlineMedium),
              const SizedBox(height: 6),
              Text(
                'Quick-access documentation and handy Infovia snippets.',
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 20),
              Card(
                child: Column(
                  children: [
                    for (var i = 0; i < _items.length; i++) ...[
                      if (i > 0) const Divider(indent: 68),
                      ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 12,
                        ),
                        leading: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: _items[i].color.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            _items[i].icon,
                            color: _items[i].color,
                            size: 22,
                          ),
                        ),
                        title: Row(
                          children: [
                            Expanded(
                              child: Text(
                                _items[i].title,
                                style: theme.textTheme.titleSmall,
                              ),
                            ),
                            Text(
                              _items[i].tag,
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: _items[i].color,
                              ),
                            ),
                          ],
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Text(
                            _items[i].content,
                            style: theme.textTheme.bodyMedium,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 26),
              Text('Real-World Examples', style: theme.textTheme.titleMedium),
              const SizedBox(height: 6),
              Text(
                'Simple everyday scenarios explaining eligibility, documents, benefits, and application process.',
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 12),
              for (final service in ServiceCatalog.items) ...[
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: service.color.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            service.icon,
                            color: service.color,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                service.title,
                                style: theme.textTheme.titleSmall,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                service.realWorldExample,
                                style: theme.textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _ReferenceItem {
  const _ReferenceItem({
    required this.title,
    required this.tag,
    required this.content,
    required this.icon,
    required this.color,
  });

  final String title;
  final String tag;
  final String content;
  final IconData icon;
  final Color color;
}

class _SettingsSheet extends StatelessWidget {
  const _SettingsSheet({
    required this.authService,
    required this.themeMode,
    required this.onThemeModeChanged,
  });

  final AuthService authService;
  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeModeChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final user = authService.currentUser;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Settings', style: theme.textTheme.titleLarge),
          const SizedBox(height: 16),
          Text('Theme Mode', style: theme.textTheme.titleSmall),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: SegmentedButton<ThemeMode>(
              segments: const [
                ButtonSegment(
                  value: ThemeMode.system,
                  label: Text('System'),
                  icon: Icon(Icons.brightness_auto_outlined),
                ),
                ButtonSegment(
                  value: ThemeMode.light,
                  label: Text('Light'),
                  icon: Icon(Icons.light_mode_outlined),
                ),
                ButtonSegment(
                  value: ThemeMode.dark,
                  label: Text('Dark'),
                  icon: Icon(Icons.dark_mode_outlined),
                ),
              ],
              selected: {themeMode},
              onSelectionChanged: (selection) {
                onThemeModeChanged(selection.first);
                Navigator.of(context).pop();
              },
            ),
          ),
          const SizedBox(height: 20),
          const Divider(),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.person_outline_rounded),
            title: Text(user?.name ?? 'Guest User'),
            subtitle: Text(user?.email ?? 'Not signed in'),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () {
              Navigator.of(context).pop();
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => ProfileScreen(authService: authService),
                ),
              );
            },
          ),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.error,
              ),
              onPressed: () {
                authService.logout();
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute<void>(
                    builder: (_) => LoginScreen(
                      authService: authService,
                      themeMode: themeMode,
                      onThemeModeChanged: onThemeModeChanged,
                    ),
                  ),
                  (route) => false,
                );
              },
              icon: const Icon(Icons.logout_rounded),
              label: const Text('Sign Out'),
            ),
          ),
        ],
      ),
    );
  }
}
