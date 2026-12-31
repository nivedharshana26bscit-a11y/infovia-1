import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

/// Detailed information page for Health Scheme coverage and enrollment.
class HealthSchemeScreen extends StatefulWidget {
  const HealthSchemeScreen({super.key});

  @override
  State<HealthSchemeScreen> createState() => _HealthSchemeScreenState();
}

class _HealthSchemeScreenState extends State<HealthSchemeScreen> {
  final Set<int> _checkedDocs = {};

  static const _benefits = [
    _BenefitItem(
      icon: Icons.local_hospital_outlined,
      title: 'Cashless Hospitalization',
      description: 'Access covered treatment at empaneled public and private hospitals.',
    ),
    _BenefitItem(
      icon: Icons.family_restroom_outlined,
      title: 'Family Coverage',
      description: 'Extends essential medical protection to eligible household members.',
    ),
    _BenefitItem(
      icon: Icons.medication_outlined,
      title: 'Diagnostics & Medicines',
      description: 'Helps reduce out-of-pocket expenses for tests and prescribed care.',
    ),
    _BenefitItem(
      icon: Icons.qr_code_2_rounded,
      title: 'Digital Health E-Card',
      description: 'Quick paperless verification at hospital help desks.',
    ),
  ];

  static const _eligibilityItems = [
    'Families and individuals meeting public health scheme criteria.',
    'Holders of valid residence or household verification records.',
    'Applicants enrolled in approved socio-economic or welfare categories.',
    'Senior citizens and dependents listed under an eligible family card.',
  ];

  static const _requiredDocuments = [
    'Identity proof of the applicant and family members',
    'Residence certificate or ration card for household verification',
    'Income certificate (where required by the scheme)',
    'Active mobile number for OTP and e-card notifications',
    'Existing health card copy (for renewal or family member addition)',
  ];

  static const _procedureSteps = [
    _ProcedureStep(
      title: 'Check Scheme Eligibility',
      detail:
          'Verify your household details against the official beneficiary criteria.',
    ),
    _ProcedureStep(
      title: 'Gather Required Documents',
      detail:
          'Collect clear copies of identity, residence, and income records for your family.',
    ),
    _ProcedureStep(
      title: 'Submit Enrollment Form',
      detail:
          'Apply online or visit an authorized health kiosk to register all eligible members.',
    ),
    _ProcedureStep(
      title: 'Complete Verification',
      detail:
          'Confirm details via mobile OTP and retain your application reference number.',
    ),
    _ProcedureStep(
      title: 'Download Health E-Card',
      detail:
          'Once approved, download the e-card and present it at empaneled hospitals.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final total = _requiredDocuments.length;
    final progress = total == 0 ? 0.0 : _checkedDocs.length / total;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Health Scheme'),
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
                        colors: [Color(0xFF047857), AppColors.success],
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
                            Icons.health_and_safety_outlined,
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
                                'HEALTHCARE',
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: Colors.white.withValues(alpha: 0.85),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Health Scheme',
                                style: theme.textTheme.headlineMedium?.copyWith(
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Overview of scheme benefits, eligibility, required documents, and enrollment procedures.',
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
                          color: AppColors.success,
                        ),
                        label: Text('Est. 2–5 business days'),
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

                  // Scheme Benefits
                  Text('Scheme Benefits', style: theme.textTheme.titleMedium),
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
                                          color: AppColors.success
                                              .withValues(alpha: 0.12),
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                        child: Icon(
                                          b.icon,
                                          color: AppColors.success,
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
                          color: AppColors.success,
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
                      color: AppColors.success,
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
                            activeColor: AppColors.success,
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
                                  AppColors.success.withValues(alpha: 0.14),
                              child: Text(
                                '${i + 1}',
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: AppColors.success,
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
