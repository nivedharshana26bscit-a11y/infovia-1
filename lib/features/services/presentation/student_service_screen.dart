import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

/// Detailed information page for Student Service offerings.
class StudentServiceScreen extends StatefulWidget {
  const StudentServiceScreen({super.key});

  @override
  State<StudentServiceScreen> createState() => _StudentServiceScreenState();
}

class _StudentServiceScreenState extends State<StudentServiceScreen> {
  final Set<int> _checkedDocs = {};

  static const _availableServices = [
    _ServiceOption(
      icon: Icons.workspace_premium_outlined,
      title: 'Scholarships & Grants',
      description: 'Merit-based and need-based financial assistance programs.',
    ),
    _ServiceOption(
      icon: Icons.description_outlined,
      title: 'Academic Certificates',
      description: 'Bonafide letters, transcripts, and transfer certificates.',
    ),
    _ServiceOption(
      icon: Icons.savings_outlined,
      title: 'Fee Concessions',
      description: 'Tuition waivers, exam fee relief, and travel passes.',
    ),
    _ServiceOption(
      icon: Icons.badge_outlined,
      title: 'Student ID Verification',
      description: 'Digital verification for campus, library, and exam access.',
    ),
  ];

  static const _eligibilityItems = [
    'Students currently enrolled in recognized schools, colleges, or universities.',
    'Applicants maintaining satisfactory academic attendance and enrollment status.',
    'Students meeting family income or category criteria for financial aid.',
    'Graduating or transferring students requesting official academic records.',
  ];

  static const _benefits = [
    _BenefitItem(
      icon: Icons.account_balance_wallet_outlined,
      title: 'Financial Support',
      description: 'Reduces tuition and study costs through direct aid.',
    ),
    _BenefitItem(
      icon: Icons.directions_bus_outlined,
      title: 'Student Concessions',
      description: 'Access discounted transit passes and learning tools.',
    ),
    _BenefitItem(
      icon: Icons.bolt_rounded,
      title: 'Faster Processing',
      description: 'Centralized checklists streamline academic requests.',
    ),
    _BenefitItem(
      icon: Icons.verified_outlined,
      title: 'Verified Records',
      description: 'Accepted for higher education and job applications.',
    ),
  ];

  static const _requiredDocuments = [
    'Valid student ID card or bonafide enrollment letter',
    'Previous academic marksheet or semester transcript',
    'Identity proof (ID card or passport copy)',
    'Income or category certificate (for scholarships & fee relief)',
    'Bank passbook front page for direct benefit transfers',
  ];

  static const _procedureSteps = [
    _ProcedureStep(
      title: 'Select Student Service',
      detail:
          'Choose the scholarship, certificate, concession, or verification service you need.',
    ),
    _ProcedureStep(
      title: 'Confirm Eligibility',
      detail:
          'Review academic requirements, income limits, and submission deadlines.',
    ),
    _ProcedureStep(
      title: 'Prepare Supporting Records',
      detail:
          'Scan your student ID, marksheets, and bank details clearly in PDF or image format.',
    ),
    _ProcedureStep(
      title: 'Submit Application',
      detail:
          'Complete the online form or submit through your institution office and save the reference ID.',
    ),
    _ProcedureStep(
      title: 'Track Status & Approval',
      detail:
          'Monitor verification progress and receive your certificate or benefit disbursement.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final total = _requiredDocuments.length;
    final progress = total == 0 ? 0.0 : _checkedDocs.length / total;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Service'),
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
                        colors: [Color(0xFF4338CA), AppColors.violet],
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
                            Icons.school_outlined,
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
                                'EDUCATION',
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: Colors.white.withValues(alpha: 0.85),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Student Service',
                                style: theme.textTheme.headlineMedium?.copyWith(
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Guide to available student services, eligibility, benefits, required documents, and application steps.',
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
                          color: AppColors.violet,
                        ),
                        label: Text('Est. 4–10 business days'),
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

                  // Available Services
                  Text(
                    'Available Services',
                    style: theme.textTheme.titleMedium,
                  ),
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
                          for (final item in _availableServices)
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
                                          color: AppColors.violet
                                              .withValues(alpha: 0.12),
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                        child: Icon(
                                          item.icon,
                                          color: AppColors.violet,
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
                                              item.title,
                                              style: theme.textTheme.titleSmall,
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              item.description,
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
                              color: AppColors.violet,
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
                                          color: AppColors.violet
                                              .withValues(alpha: 0.12),
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                        child: Icon(
                                          b.icon,
                                          color: AppColors.violet,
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
                          color: AppColors.violet,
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
                      color: AppColors.violet,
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
                            activeColor: AppColors.violet,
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
                                  AppColors.violet.withValues(alpha: 0.14),
                              child: Text(
                                '${i + 1}',
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: AppColors.violet,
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

class _ServiceOption {
  const _ServiceOption({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;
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
