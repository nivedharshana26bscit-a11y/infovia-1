import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../services/data/service_catalog.dart';
import '../../services/domain/service_item.dart';
import '../../services/presentation/health_scheme_screen.dart';
import '../../services/presentation/identity_document_screen.dart';
import '../../services/presentation/residence_certificate_screen.dart';
import '../../services/presentation/service_detail_screen.dart';
import '../../services/presentation/student_service_screen.dart';
import '../data/bookmark_store.dart';

/// Dedicated Reference page with important info, document summaries,
/// application procedures, and persistently bookmarked saved cards.
class ReferenceScreen extends StatefulWidget {
  const ReferenceScreen({super.key});

  @override
  State<ReferenceScreen> createState() => _ReferenceScreenState();
}

class _ReferenceScreenState extends State<ReferenceScreen> {
  final BookmarkStore _bookmarks = BookmarkStore.instance;

  @override
  void initState() {
    super.initState();
    _bookmarks.load();
  }

  static const _importantInfo = [
    _InfoEntry(
      title: 'Layout Breakpoints',
      tag: 'UI Guide',
      content:
          'Mobile < 800px (Bottom Bar) • Tablet 800–1099px (Rail) • Desktop ≥ 1100px (Extended Rail)',
      icon: Icons.devices_outlined,
      color: AppColors.primary,
    ),
    _InfoEntry(
      title: 'Brand Color Tokens',
      tag: 'Design',
      content:
          'Primary #2563EB • Secondary #0EA5E9 • Accent #14B8A6 • Success #10B981',
      icon: Icons.palette_outlined,
      color: AppColors.secondary,
    ),
    _InfoEntry(
      title: 'Demo Credentials',
      tag: 'Auth',
      content: 'Email: demo@infovia.app • Password: Infovia@123',
      icon: Icons.key_outlined,
      color: AppColors.accent,
    ),
    _InfoEntry(
      title: 'Verification Commands',
      tag: 'CLI',
      content: 'flutter analyze lib test • flutter test',
      icon: Icons.terminal_rounded,
      color: AppColors.violet,
    ),
  ];

  void _toggleSaved(String id) {
    _bookmarks.toggle(id);
  }

  void _openService(BuildContext context, ServiceItem service) {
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
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListenableBuilder(
      listenable: _bookmarks,
      builder: (context, _) {
        final savedServices = ServiceCatalog.items
            .where((s) => _bookmarks.isSaved(s.id))
            .toList();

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
                'Important information, document summaries, application procedures, and saved cards.',
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 22),

              // Saved Cards
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Saved Cards',
                      style: theme.textTheme.titleMedium,
                    ),
                  ),
                  Text(
                    '${savedServices.length} saved',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              if (savedServices.isEmpty)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Center(
                      child: Text(
                        'No saved cards yet. Bookmark any document summary below.',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                  ),
                )
              else
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    for (final service in savedServices)
                      InputChip(
                        avatar: Icon(
                          service.icon,
                          size: 18,
                          color: service.color,
                        ),
                        label: Text(service.title),
                        onPressed: () => _openService(context, service),
                        onDeleted: () => _bookmarks.remove(service.id),
                        deleteButtonTooltipMessage: 'Remove bookmark',
                      ),
                  ],
                ),
              const SizedBox(height: 26),

              // Important Information
              Text(
                'Important Information',
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 10),
              Card(
                child: Column(
                  children: [
                    for (var i = 0; i < _importantInfo.length; i++) ...[
                      if (i > 0) const Divider(indent: 68),
                      ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 10,
                        ),
                        leading: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color:
                                _importantInfo[i].color.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            _importantInfo[i].icon,
                            color: _importantInfo[i].color,
                            size: 22,
                          ),
                        ),
                        title: Row(
                          children: [
                            Expanded(
                              child: Text(
                                _importantInfo[i].title,
                                style: theme.textTheme.titleSmall,
                              ),
                            ),
                            Text(
                              _importantInfo[i].tag,
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: _importantInfo[i].color,
                              ),
                            ),
                          ],
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Text(
                            _importantInfo[i].content,
                            style: theme.textTheme.bodyMedium,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 26),

              // Document Summaries
              Text('Document Summaries', style: theme.textTheme.titleMedium),
              const SizedBox(height: 6),
              Text(
                'Quick overview of required documents with bookmarking.',
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 12),
              for (final service in ServiceCatalog.items) ...[
                () {
                  final isSaved = _bookmarks.isSaved(service.id);
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(9),
                                decoration: BoxDecoration(
                                  color: service.color.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(11),
                                ),
                                child: Icon(
                                  service.icon,
                                  color: service.color,
                                  size: 20,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      service.title,
                                      style: theme.textTheme.titleSmall,
                                    ),
                                    Text(
                                      '${service.requiredDocuments.length} required documents • ${service.processingTime}',
                                      style: theme.textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                tooltip: isSaved ? 'Remove saved' : 'Save card',
                                onPressed: () => _toggleSaved(service.id),
                                icon: Icon(
                                  isSaved
                                      ? Icons.bookmark_rounded
                                      : Icons.bookmark_border_rounded,
                                  color: isSaved ? service.color : null,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          for (final doc in service.requiredDocuments)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(
                                    Icons.check_rounded,
                                    size: 16,
                                    color: service.color,
                                  ),
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      doc,
                                      style: theme.textTheme.bodySmall,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                }(),
                const SizedBox(height: 12),
              ],
              const SizedBox(height: 14),

              // Application Procedures
              Text(
                'Application Procedures',
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              for (final service in ServiceCatalog.items) ...[
                Card(
                  child: ExpansionTile(
                    leading: Icon(service.icon, color: service.color),
                    title: Text(
                      service.title,
                      style: theme.textTheme.titleSmall,
                    ),
                    subtitle: Text(
                      '${service.steps.length} simple steps',
                      style: theme.textTheme.bodySmall,
                    ),
                    children: [
                      for (var i = 0; i < service.steps.length; i++)
                        ListTile(
                          dense: true,
                          leading: CircleAvatar(
                            radius: 12,
                            backgroundColor:
                                service.color.withValues(alpha: 0.14),
                            child: Text(
                              '${i + 1}',
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: service.color,
                              ),
                            ),
                          ),
                          title: Text(
                            service.steps[i],
                            style: theme.textTheme.bodySmall,
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
              ],
              const SizedBox(height: 14),

              // Real-World Examples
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
      },
    );
  }
}

class _InfoEntry {
  const _InfoEntry({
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
