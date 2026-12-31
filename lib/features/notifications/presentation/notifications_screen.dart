import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

/// Displays important updates about public information cards and procedures.
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final Set<String> _readIds = {};

  static const _items = [
    _NoticeItem(
      id: 'id-update',
      title: 'Identity Document Checklist Updated',
      body:
          'Digital birth certificates and recent utility bills are now clearly listed under required documents.',
      category: 'Identity Document',
      timeAgo: 'Today',
      icon: Icons.badge_outlined,
      color: AppColors.primary,
    ),
    _NoticeItem(
      id: 'res-proc',
      title: 'Residence Certificate Faster Review',
      body:
          'Ensure your self-declaration is signed to keep verification within 3–5 business days.',
      category: 'Residence Certificate',
      timeAgo: 'Yesterday',
      icon: Icons.home_work_outlined,
      color: AppColors.accent,
    ),
    _NoticeItem(
      id: 'stu-scholar',
      title: 'Student Service Reminder',
      body:
          'Keep your bonafide enrollment letter and bank passbook front page ready for scholarship applications.',
      category: 'Student Service',
      timeAgo: '2 days ago',
      icon: Icons.school_outlined,
      color: AppColors.violet,
    ),
    _NoticeItem(
      id: 'health-ecard',
      title: 'Health Scheme E-Card Tip',
      body:
          'Use an active mobile number during enrollment to receive your OTP and downloadable health e-card.',
      category: 'Health Scheme',
      timeAgo: '4 days ago',
      icon: Icons.health_and_safety_outlined,
      color: AppColors.success,
    ),
  ];

  void _markAllRead() {
    setState(() {
      for (final item in _items) {
        _readIds.add(item.id);
      }
    });
  }

  void _toggleRead(String id) {
    setState(() {
      if (_readIds.contains(id)) {
        _readIds.remove(id);
      } else {
        _readIds.add(id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final unreadCount = _items.length - _readIds.length;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          unreadCount > 0 ? 'Notifications ($unreadCount)' : 'Notifications',
        ),
        actions: [
          if (unreadCount > 0)
            TextButton(
              onPressed: _markAllRead,
              child: const Text('Mark all read'),
            ),
        ],
      ),
      body: SafeArea(
        child: ListView.separated(
          padding: const EdgeInsets.all(20),
          itemCount: _items.length,
          separatorBuilder: (_, _) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final item = _items[index];
            final isUnread = !_readIds.contains(item.id);

            return Card(
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => _toggleRead(item.id),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: item.color.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(item.icon, color: item.color, size: 22),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    item.category.toUpperCase(),
                                    style: theme.textTheme.labelSmall?.copyWith(
                                      color: item.color,
                                    ),
                                  ),
                                ),
                                Text(
                                  item.timeAgo,
                                  style: theme.textTheme.bodySmall,
                                ),
                                if (isUnread) ...[
                                  const SizedBox(width: 6),
                                  Container(
                                    width: 8,
                                    height: 8,
                                    decoration: BoxDecoration(
                                      color: item.color,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              item.title,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: isUnread
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              item.body,
                              style: theme.textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _NoticeItem {
  const _NoticeItem({
    required this.id,
    required this.title,
    required this.body,
    required this.category,
    required this.timeAgo,
    required this.icon,
    required this.color,
  });

  final String id;
  final String title;
  final String body;
  final String category;
  final String timeAgo;
  final IconData icon;
  final Color color;
}
