import 'package:flutter/material.dart';

import '../domain/service_item.dart';

/// Detail view for a selected service with interactive document checklist.
class ServiceDetailScreen extends StatefulWidget {
  const ServiceDetailScreen({
    super.key,
    required this.service,
  });

  final ServiceItem service;

  @override
  State<ServiceDetailScreen> createState() => _ServiceDetailScreenState();
}

class _ServiceDetailScreenState extends State<ServiceDetailScreen> {
  final Set<int> _checkedDocs = {};

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final service = widget.service;
    final totalDocs = service.requiredDocuments.length;
    final progress = totalDocs == 0 ? 0.0 : _checkedDocs.length / totalDocs;

    return Scaffold(
      appBar: AppBar(
        title: Text(service.title),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 820),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: service.color.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: service.color.withValues(alpha: 0.25),
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: service.color,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Icon(
                            service.icon,
                            color: Colors.white,
                            size: 28,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                service.category.toUpperCase(),
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: service.color,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                service.title,
                                style: theme.textTheme.headlineSmall,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                service.summary,
                                style: theme.textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      Chip(
                        avatar: Icon(
                          Icons.schedule_rounded,
                          size: 18,
                          color: service.color,
                        ),
                        label: Text('Est. ${service.processingTime}'),
                      ),
                      Chip(
                        avatar: Icon(
                          Icons.verified_user_outlined,
                          size: 18,
                          color: service.color,
                        ),
                        label: Text(service.eligibility),
                      ),
                      Chip(
                        avatar: Icon(
                          Icons.assignment_turned_in_outlined,
                          size: 18,
                          color: service.color,
                        ),
                        label: Text(service.basicQualification),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Required Documents',
                          style: theme.textTheme.titleMedium,
                        ),
                      ),
                      Text(
                        '${_checkedDocs.length}/$totalDocs ready',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: service.color,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 6,
                      color: service.color,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Card(
                    child: Column(
                      children: [
                        for (var i = 0;
                            i < service.requiredDocuments.length;
                            i++) ...[
                          if (i > 0) const Divider(),
                          CheckboxListTile(
                            value: _checkedDocs.contains(i),
                            activeColor: service.color,
                            onChanged: (checked) {
                              setState(() {
                                if (checked == true) {
                                  _checkedDocs.add(i);
                                } else {
                                  _checkedDocs.remove(i);
                                }
                              });
                            },
                            title: Text(
                              service.requiredDocuments[i],
                              style: theme.textTheme.bodyMedium?.copyWith(
                                decoration: _checkedDocs.contains(i)
                                    ? TextDecoration.lineThrough
                                    : null,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text('Application Steps', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 12),
                  Card(
                    child: Column(
                      children: [
                        for (var i = 0; i < service.steps.length; i++) ...[
                          if (i > 0) const Divider(indent: 60),
                          ListTile(
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 6,
                            ),
                            leading: CircleAvatar(
                              radius: 15,
                              backgroundColor:
                                  service.color.withValues(alpha: 0.14),
                              child: Text(
                                '${i + 1}',
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: service.color,
                                ),
                              ),
                            ),
                            title: Text(
                              service.steps[i],
                              style: theme.textTheme.bodyLarge,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
