import 'package:flutter/material.dart';

/// Immutable model describing an Infovia citizen or student service.
class ServiceItem {
  const ServiceItem({
    required this.id,
    required this.title,
    required this.category,
    required this.summary,
    required this.icon,
    required this.color,
    required this.processingTime,
    required this.eligibility,
    required this.basicQualification,
    required this.requiredDocuments,
    required this.steps,
    required this.realWorldExample,
    this.keywords = const [],
  });

  final String id;
  final String title;
  final String category;
  final String summary;
  final IconData icon;
  final Color color;
  final String processingTime;
  final String eligibility;
  final String basicQualification;
  final List<String> requiredDocuments;
  final List<String> steps;
  final String realWorldExample;
  final List<String> keywords;
}
