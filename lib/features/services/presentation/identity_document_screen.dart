import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

/// Detailed information page for Identity Document services.
class IdentityDocumentScreen extends StatefulWidget {
  const IdentityDocumentScreen({super.key});

  @override
  State<IdentityDocumentScreen> createState() => _IdentityDocumentScreenState();
}

class _IdentityDocumentScreenState extends State<IdentityDocumentScreen> {
  final Set<int> _checkedDocs = {};

  static const _eligibilityItems = [
    'Citizens and permanent residents of all age groups.',
    'New applicants requesting an identity document for the first time.',
    'Existing holders needing demographic updates, photo renewal, or replacement.',
    'Minors applying through a parent or legal guardian with supporting records.',
  ];

  static const _benefits = [
    _BenefitItem(
      icon: Icons.verified_user_outlined,
      title: 'Trusted Proof',
      description: 'Accepted across banks, offices, and public portals.',
    ),
    _BenefitItem(
      icon: Icons.speed_rounded,
      title: 'Faster Services',
      description: 'Simplifies verification for certificates and schemes.',
    ),
    _BenefitItem(
      icon: Icons.account_balance_outlined,
      title: 'Financial Access',
      description: 'Enables opening bank accounts and digital payments.',
    ),
    _BenefitItem(
      icon: Icons.security_rounded,
      title: 'Identity Protection',
      description: 'Reduces duplication with unique verified records.',
    ),
  ];

  static const _requiredDocuments = [
    'Proof of Date of Birth (birth certificate, passport, or school record)',
    'Proof of Address (utility bill, lease agreement, or property receipt)',
    'Recent passport-size photograph with plain background',
    'Existing identity card copy (for renewal, correction, or update)',
    'Parent/guardian ID proof (applicable only for minor applicants)',
  ];

  static const _procedureSteps = [
    _ProcedureStep(
      title: 'Prepare Documents',
      detail:
          'Collect valid original documents and clear digital scans for identity, age, and address.',
    ),
    _ProcedureStep(
      title: 'Complete Application',
      detail:
          'Fill out the identity document form accurately, matching names and dates across all records.',
    ),
    _ProcedureStep(
      title: 'Submit & Verify',
      detail:
          'Upload documents online or visit an authorized service center for biometric or document verification.',
    ),
    _ProcedureStep(
      title: 'Save Reference Number',
      detail:
          'Keep the acknowledgment slip or tracking ID to monitor your application status.',
    ),
    _ProcedureStep(
      title: 'Receive Identity Document',
      detail:
          'Download the verified digital copy once approved, or receive the physical card at your address.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final total = _requiredDocuments.length;
    final progress = total == 0 ? 0.0 : _checkedDocs.length / total;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Identity Document'),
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
                  // Header Banner
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: AppColors.heroGradient,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.18),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.3),
                            ),
                          ),
                          child: const Icon(
                            Icons.badge_outlined,
                            color: Colors.white,
                            size: 32,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'CIVIL RECORDS',
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: Colors.white.withValues(alpha: 0.85),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Identity Document',
                                style: theme.textTheme.headlineMedium?.copyWith(
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Official guide covering purpose, eligibility, benefits, required documents, and step-by-step application.',
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: Colors.white.withValues(alpha: 0.9),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      const Chip(
                        avatar: Icon(
                          Icons.schedule_rounded,
                          size: 18,
                          color: AppColors.primary,
                        ),
                        label: Text('Est. 5–7 business days'),
                      ),
                      const Chip(
                        avatar: Icon(
                          Icons.public_rounded,
                          size: 18,
                          color: AppColors.secondary,
                        ),
                        label: Text('Valid nationwide'),
                      ),
                      Chip(
                        avatar: const Icon(
                          Icons.checklist_rounded,
                          size: 18,
                          color: AppColors.success,
                        ),
                        label: Text('$total Required Documents'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 26),

                  // Purpose
                  Text('Purpose', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 10),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Text(
                        'An Identity Document serves as your primary official proof of identity. It enables secure verification when accessing public services, banking, education, healthcare schemes, and legal documentation while reducing the risk of duplicate or inaccurate records.',
                        style: theme.textTheme.bodyLarge,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Eligibility
                  Text('Eligibility', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 10),
                  Card(
                    child: Column(
                      children: [
                        for (var i = 0; i < _eligibilityItems.length; i++) ...[
                          if (i > 0) const Divider(indent: 52),
                          ListTile(
                            leading: const Icon(
                              Icons.check_circle_outline_rounded,
                              color: AppColors.success,
                            ),
                            title: Text(
                              _eligibilityItems[i],
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: theme.colorScheme.onSurface,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Benefits
                  Text('Benefits', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 10),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final columns = constraints.maxWidth >= 600 ? 2 : 1;
                      const spacing = 12.0;
                      final width =
                          (constraints.maxWidth - spacing * (columns - 1)) /
                              columns;

                      return Wrap(
                        spacing: spacing,
                        runSpacing: spacing,
                        children: [
                          for (final b in _benefits)
                            SizedBox(
                              width: width,
                              child: Card(
                                child: Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                          color: AppColors.primary
                                              .withValues(alpha: 0.1),
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                        child: Icon(
                                          b.icon,
                                          color: AppColors.primary,
                                          size: 20,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              b.title,
                                              style: theme.textTheme.titleSmall,
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              b.description,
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
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 24),

                  // Required Documents
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Required Documents',
                          style: theme.textTheme.titleMedium,
                        ),
                      ),
                      Text(
                        '${_checkedDocs.length}/$total ready',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: AppColors.primary,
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
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Card(
                    child: Column(
                      children: [
                        for (var i = 0; i < _requiredDocuments.length; i++) ...[
                          if (i > 0) const Divider(),
                          CheckboxListTile(
                            value: _checkedDocs.contains(i),
                            activeColor: AppColors.primary,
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
                              _requiredDocuments[i],
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: theme.colorScheme.onSurface,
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

                  // Application Procedure
                  Text(
                    'Application Procedure',
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  Card(
                    child: Column(
                      children: [
                        for (var i = 0; i < _procedureSteps.length; i++) ...[
                          if (i > 0) const Divider(indent: 62),
                          ListTile(
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            leading: CircleAvatar(
                              radius: 16,
                              backgroundColor:
                                  AppColors.primary.withValues(alpha: 0.14),
                              child: Text(
                                '${i + 1}',
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                            title: Text(
                              _procedureSteps[i].title,
                              style: theme.textTheme.titleSmall,
                            ),
                            subtitle: Padding(
                              padding: const EdgeInsets.only(top: 4),
                              child: Text(
                                _procedureSteps[i].detail,
                                style: theme.textTheme.bodyMedium,
                              ),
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

class _BenefitItem {
  const _BenefitItem({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;
}

class _ProcedureStep {
  const _ProcedureStep({
    required this.title,
    required this.detail,
  });

  final String title;
  final String detail;
}
