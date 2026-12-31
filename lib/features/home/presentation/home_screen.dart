import 'package:flutter/material.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/infovia_logo.dart';
import '../../../core/widgets/metric_card.dart';
import '../../auth/data/auth_service.dart';
import '../../auth/presentation/login_screen.dart';

/// Responsive main shell for Infovia with adaptive navigation.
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
      label: 'Overview',
      icon: Icons.dashboard_outlined,
      selectedIcon: Icons.dashboard_rounded,
    ),
    _NavDestination(
      label: 'Explore',
      icon: Icons.explore_outlined,
      selectedIcon: Icons.explore_rounded,
    ),
    _NavDestination(
      label: 'Settings',
      icon: Icons.tune_outlined,
      selectedIcon: Icons.tune_rounded,
    ),
  ];

  void _onDestinationSelected(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 800;
        final isExtended = constraints.maxWidth >= 1100;

        final page = switch (_selectedIndex) {
          0 => _OverviewTab(
              onExploreTap: () => _onDestinationSelected(1),
              onSettingsTap: () => _onDestinationSelected(2),
            ),
          1 => const _ExploreTab(),
          _ => _SettingsTab(
              authService: widget.authService,
              themeMode: widget.themeMode,
              onThemeModeChanged: widget.onThemeModeChanged,
            ),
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
              Padding(
                padding: const EdgeInsets.only(right: 16),
                child: IconButton(
                  tooltip: 'Toggle theme',
                  onPressed: () {
                    final next = Theme.of(context).brightness == Brightness.dark
                        ? ThemeMode.light
                        : ThemeMode.dark;
                    widget.onThemeModeChanged(next);
                  },
                  icon: Icon(
                    Theme.of(context).brightness == Brightness.dark
                        ? Icons.light_mode_outlined
                        : Icons.dark_mode_outlined,
                  ),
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

class _OverviewTab extends StatelessWidget {
  const _OverviewTab({
    required this.onExploreTap,
    required this.onSettingsTap,
  });

  final VoidCallback onExploreTap;
  final VoidCallback onSettingsTap;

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
              _HeroBanner(
                onExploreTap: onExploreTap,
                onSettingsTap: onSettingsTap,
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
                      icon: Icons.layers_outlined,
                      label: 'Active Modules',
                      value: '06',
                      accentColor: AppColors.primary,
                      trendLabel: 'Ready',
                    ),
                    MetricCard(
                      icon: Icons.insights_rounded,
                      label: 'Insights Tracked',
                      value: '124',
                      accentColor: AppColors.secondary,
                      trendLabel: '+12%',
                    ),
                    MetricCard(
                      icon: Icons.verified_outlined,
                      label: 'Quality Score',
                      value: '99%',
                      accentColor: AppColors.success,
                      trendLabel: 'Stable',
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
              const SizedBox(height: 28),
              Text('Core Capabilities', style: theme.textTheme.titleMedium),
              const SizedBox(height: 12),
              const _FeatureListCard(
                items: [
                  _FeatureItem(
                    icon: Icons.palette_outlined,
                    title: 'Unified Color System',
                    subtitle:
                        'Brand, neutral, and semantic tokens balanced for both light and dark surfaces.',
                    color: AppColors.primary,
                  ),
                  _FeatureItem(
                    icon: Icons.text_fields_rounded,
                    title: 'Structured Typography',
                    subtitle:
                        'Consistent display, heading, body, and label hierarchy across every screen.',
                    color: AppColors.secondary,
                  ),
                  _FeatureItem(
                    icon: Icons.view_quilt_outlined,
                    title: 'Responsive Layouts',
                    subtitle:
                        'Seamlessly adapts between mobile bottom navigation and desktop side rails.',
                    color: AppColors.accent,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeroBanner extends StatelessWidget {
  const _HeroBanner({
    required this.onExploreTap,
    required this.onSettingsTap,
  });

  final VoidCallback onExploreTap;
  final VoidCallback onSettingsTap;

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
            'Welcome to ${AppConstants.appName}',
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
                onPressed: onExploreTap,
                icon: const Icon(Icons.explore_rounded, size: 18),
                label: const Text('Explore Modules'),
              ),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: BorderSide(color: Colors.white.withValues(alpha: 0.45)),
                ),
                onPressed: onSettingsTap,
                icon: const Icon(Icons.tune_rounded, size: 18),
                label: const Text('Appearance'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FeatureItem {
  const _FeatureItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
}

class _FeatureListCard extends StatelessWidget {
  const _FeatureListCard({required this.items});

  final List<_FeatureItem> items;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Column(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) const Divider(indent: 64),
            ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 10,
              ),
              leading: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: items[i].color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(items[i].icon, color: items[i].color, size: 22),
              ),
              title: Text(items[i].title, style: theme.textTheme.titleSmall),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  items[i].subtitle,
                  style: theme.textTheme.bodyMedium,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _ExploreTab extends StatefulWidget {
  const _ExploreTab();

  @override
  State<_ExploreTab> createState() => _ExploreTabState();
}

class _ExploreTabState extends State<_ExploreTab> {
  String _query = '';
  String _category = 'All';

  static const _categories = ['All', 'Design', 'Core', 'Tools'];

  static const _modules = [
    _ModuleData(
      title: 'Color Palette',
      category: 'Design',
      description: 'Consistent primary, secondary, and semantic tokens.',
      icon: Icons.color_lens_outlined,
      color: AppColors.primary,
    ),
    _ModuleData(
      title: 'Typography Scale',
      category: 'Design',
      description: 'Clear visual hierarchy from display headings to labels.',
      icon: Icons.text_format_rounded,
      color: AppColors.secondary,
    ),
    _ModuleData(
      title: 'Adaptive Shell',
      category: 'Core',
      description: 'Navigation bar on mobile and navigation rail on desktop.',
      icon: Icons.view_quilt_outlined,
      color: AppColors.accent,
    ),
    _ModuleData(
      title: 'Theme Controller',
      category: 'Core',
      description: 'Instant switching between light, dark, and system themes.',
      icon: Icons.brightness_6_outlined,
      color: AppColors.violet,
    ),
    _ModuleData(
      title: 'Metric Cards',
      category: 'Tools',
      description: 'Reusable KPI widgets with icon badges and trend pills.',
      icon: Icons.analytics_outlined,
      color: AppColors.success,
    ),
    _ModuleData(
      title: 'Quality Checks',
      category: 'Tools',
      description: 'Widget tests and static analysis keeping code reliable.',
      icon: Icons.verified_user_outlined,
      color: AppColors.warning,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final filtered = _modules.where((m) {
      final matchesCategory = _category == 'All' || m.category == _category;
      final q = _query.trim().toLowerCase();
      final matchesQuery = q.isEmpty ||
          m.title.toLowerCase().contains(q) ||
          m.description.toLowerCase().contains(q);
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
              Text('Explore Infovia', style: theme.textTheme.headlineMedium),
              const SizedBox(height: 6),
              Text(
                'Browse the building blocks powering the interface.',
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 18),
              TextField(
                onChanged: (value) => setState(() => _query = value),
                decoration: const InputDecoration(
                  hintText: 'Search modules...',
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
                        'No modules match your search.',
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
                        for (final mod in filtered)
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
                                            color: mod.color
                                                .withValues(alpha: 0.12),
                                            borderRadius:
                                                BorderRadius.circular(11),
                                          ),
                                          child: Icon(
                                            mod.icon,
                                            color: mod.color,
                                            size: 20,
                                          ),
                                        ),
                                        const Spacer(),
                                        Text(
                                          mod.category,
                                          style: theme.textTheme.labelSmall,
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 14),
                                    Text(
                                      mod.title,
                                      style: theme.textTheme.titleSmall,
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      mod.description,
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

class _ModuleData {
  const _ModuleData({
    required this.title,
    required this.category,
    required this.description,
    required this.icon,
    required this.color,
  });

  final String title;
  final String category;
  final String description;
  final IconData icon;
  final Color color;
}

class _SettingsTab extends StatelessWidget {
  const _SettingsTab({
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

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Settings', style: theme.textTheme.headlineMedium),
              const SizedBox(height: 6),
              Text(
                'Customize appearance and view application details.',
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 22),
              Text('Appearance', style: theme.textTheme.titleMedium),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Theme Mode', style: theme.textTheme.titleSmall),
                      const SizedBox(height: 6),
                      Text(
                        'Choose how Infovia looks across your device.',
                        style: theme.textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 16),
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
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 22),
              Text('Account', style: theme.textTheme.titleMedium),
              const SizedBox(height: 12),
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.person_outline_rounded),
                      title: Text(user?.name ?? 'Guest User'),
                      subtitle: Text(user?.email ?? 'Not signed in'),
                    ),
                    const Divider(),
                    ListTile(
                      leading: const Icon(
                        Icons.logout_rounded,
                        color: AppColors.error,
                      ),
                      title: Text(
                        'Sign Out',
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: AppColors.error,
                        ),
                      ),
                      onTap: () {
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
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              Text('About', style: theme.textTheme.titleMedium),
              const SizedBox(height: 12),
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.auto_awesome_rounded),
                      title: const Text('Application'),
                      trailing: Text(
                        AppConstants.appName,
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                    const Divider(),
                    ListTile(
                      leading: const Icon(Icons.tag_rounded),
                      title: const Text('Version'),
                      trailing: Text(
                        AppConstants.appVersion,
                        style: theme.textTheme.bodyMedium,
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
  }
}
