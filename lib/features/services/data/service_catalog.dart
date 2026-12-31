import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../domain/service_item.dart';

/// Static catalog of core Infovia service cards.
abstract final class ServiceCatalog {
  static const List<ServiceItem> items = [
    ServiceItem(
      id: 'identity-document',
      title: 'Identity Document',
      category: 'Civil Records',
      summary:
          'Apply for, update, or verify official government identity records with clear document guidance.',
      icon: Icons.badge_outlined,
      color: AppColors.primary,
      processingTime: '5–7 business days',
      eligibility: 'All registered citizens and residents.',
      basicQualification: 'No minimum education required; valid birth/age proof.',
      requiredDocuments: [
        'Proof of date of birth (birth certificate or school record)',
        'Current address proof (utility bill or rental agreement)',
        'Recent passport-size photograph',
        'Existing ID copy (for updates or renewals)',
      ],
      steps: [
        'Prepare and scan all required supporting documents.',
        'Complete the identity application form accurately.',
        'Submit your details at the nearest service center or portal.',
        'Track approval status and download the verified ID card.',
      ],
      realWorldExample:
          'Riya, age 18, wants to open a bank account. She is eligible as a registered citizen, gathers her birth certificate, utility bill, and photo, submits the ID form at a service center, and uses the verified card for instant KYC.',
      keywords: ['id', 'aadhaar', 'identity', 'kyc', 'passport', 'citizen', 'card'],
    ),
    ServiceItem(
      id: 'residence-certificate',
      title: 'Residence Certificate',
      category: 'Local Verification',
      summary:
          'Obtain official proof of residence required for education, banking, and public welfare services.',
      icon: Icons.home_work_outlined,
      color: AppColors.accent,
      processingTime: '3–5 business days',
      eligibility: 'Individuals residing at the stated address continuously.',
      basicQualification: 'Continuous local stay with valid address proof.',
      requiredDocuments: [
        'Valid identity proof (ID card or passport)',
        'Address verification (electricity, water, or gas bill)',
        'Property tax receipt or registered lease agreement',
        'Self-declaration form signed by the applicant',
      ],
      steps: [
        'Gather valid identity and address verification documents.',
        'Fill out the residence certificate request form.',
        'Attach the signed self-declaration and submit.',
        'Collect the digitally signed residence certificate once approved.',
      ],
      realWorldExample:
          'Arjun moved for college and lived in the city for 3 years. He qualifies as a continuous resident, uploads his ID, electricity bill, lease, and self-declaration, and receives a digital certificate for his local quota admission.',
      keywords: ['residence', 'domicile', 'address', 'proof', 'certificate', 'local', 'lease'],
    ),
    ServiceItem(
      id: 'student-service',
      title: 'Student Service',
      category: 'Education',
      summary:
          'Access scholarship information, academic certificates, fee concessions, and student ID guidance.',
      icon: Icons.school_outlined,
      color: AppColors.violet,
      processingTime: '4–10 business days',
      eligibility: 'Enrolled school, college, and university students.',
      basicQualification: 'Active enrollment in a recognized institution.',
      requiredDocuments: [
        'Valid student ID card or bonafide enrollment letter',
        'Previous academic marksheet or transcript',
        'Income or category certificate (if applying for scholarships)',
        'Bank passbook front page for direct benefit transfers',
      ],
      steps: [
        'Select the student service or scholarship you need.',
        'Verify eligibility criteria and deadline dates.',
        'Upload your academic and bank details clearly.',
        'Keep the reference number to track disbursement or approval.',
      ],
      realWorldExample:
          'Meera is a first-year B.Sc. student applying for a scholarship. She is eligible through active enrollment, submits her student ID, marksheet, income certificate, and bank passbook, and tracks approval online to receive tuition support.',
      keywords: ['student', 'scholarship', 'college', 'school', 'education', 'bonafide', 'fees'],
    ),
    ServiceItem(
      id: 'health-scheme',
      title: 'Health Scheme',
      category: 'Healthcare',
      summary:
          'Explore public health coverage, beneficiary enrollment steps, and hospital cashless care benefits.',
      icon: Icons.health_and_safety_outlined,
      color: AppColors.success,
      processingTime: '2–5 business days',
      eligibility: 'Eligible families and individuals under public health norms.',
      basicQualification: 'Verified household ID meeting income/category norms.',
      requiredDocuments: [
        'Identity proof of the applicant and family members',
        'Residence or ration card for household verification',
        'Income certificate (where applicable)',
        'Active mobile number for e-card confirmation',
      ],
      steps: [
        'Check scheme eligibility using your household details.',
        'Submit identity and family member verification records.',
        'Receive approval SMS and download your health e-card.',
        'Present the e-card at empaneled hospitals for covered care.',
      ],
      realWorldExample:
          'A family of four qualifies under public health norms. Using their ID proofs, ration card, income record, and mobile number, they enroll at a kiosk, download their health e-card, and receive cashless hospital care when needed.',
      keywords: ['health', 'medical', 'hospital', 'insurance', 'cashless', 'scheme', 'ecard'],
    ),
  ];
}
