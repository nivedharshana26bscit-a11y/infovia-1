import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

/// Detailed information page for Residence Certificate services.
class ResidenceCertificateScreen extends StatefulWidget {
  const ResidenceCertificateScreen({super.key});

  @override
  State<ResidenceCertificateScreen> createState() =>
      _ResidenceCertificateScreenState();
}

class _ResidenceCertificateScreenState
    extends State<ResidenceCertificateScreen> {
  final Set<int> _checkedDocs = {};

  static const _eligibilityItems = [
    'Residents who have lived continuously at the stated address for the required period.',
    'Property owners, registered tenants, and legal dependents residing with family.',
    'Students or employees needing local address verification for official submissions.',
    'Applicants submitting valid identity and address supporting records.',
  ];

  static const _benefits = [
    _BenefitItem(
      icon: Icons.school_outlined,
      title: 'Education Admissions',
      description: 'Required for local quota seats, scholarships, and hostels.',
    ),
    _BenefitItem(
      icon: Icons.account_balance_outlined,
      title: 'Public Schemes',
      description: 'Establishes eligibility for state and municipal welfare.',
    ),
    _BenefitItem(
      icon: Icons.work_outline_rounded,
      title: 'Employment & KYC',
      description: 'Simplifies background and local address verification.',
    ),
    _BenefitItem(
      icon: Icons.verified_outlined,
      title: 'Official Proof',
      description: 'Recognized legal confirmation of current residential address.',
    ),
  ];

  static const _requiredDocuments = [
    'Valid identity proof (ID card, passport, or driver license)',
    'Recent address proof (electricity, water, or gas utility bill)',
    'Property tax receipt or registered rental/lease agreement',
    'Self-declaration form confirming continuous residence',
    'Recent passport-size photograph of the applicant',
  ];

  static const _procedureSteps = [
    _ProcedureStep(
      title: 'Collect Verification Records',
      detail:
          'Gather your identity proof, utility bill, and property or rental agreement.',
    ),
    _ProcedureStep(
      title: 'Fill Out the Request Form',
      detail:
          'Enter your full address details accurately, matching your supporting documents.',
    ),
    _ProcedureStep(
      title: 'Sign Self-Declaration',
      detail:
          'Complete and attach the signed declaration confirming your period of residence.',
    ),
    _ProcedureStep(
      title: 'Submit for Local Verification',
      detail:
          'Apply online or at the authorized local office and retain your tracking number.',
    ),
    _ProcedureStep(
      title: 'Download Certificate',
      detail:
          'Once approved, download your digitally signed Residence Certificate.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final total = _requiredDocuments.length;
    final progress = total == 0 ? 0.0 : _checkedDocs.length / total;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Residence Certificate'),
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
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF0F766E), AppColors.accent],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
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
                            Icons.home_work_outlined,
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
                                'LOCAL VERIFICATION',
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: Colors.white.withValues(alpha: 0.85),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Residence Certificate',
                                style: theme.textTheme.headlineMedium?.copyWith(
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Complete guide to eligibility, benefits, required documents, and application procedures.',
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
                          color: AppColors.accent,
                        ),
                        label: Text('Est. 3–5 business days'),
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
                              color: AppColors.accent,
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
                                          color: AppColors.accent
                                              .withValues(alpha: 0.12),
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                        child: Icon(
                                          b.icon,
                                          color: AppColors.accent,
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
                          color: AppColors.accent,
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
                      color: AppColors.accent,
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
                            activeColor: AppColors.accent,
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
                                  AppColors.accent.withValues(alpha: 0.14),
                              child: Text(
                                '${i + 1}',
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: AppColors.accent,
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
