import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  // Mock data for notifications
  final List<Map<String, dynamic>> _notifications = [
    {
      'id': '1',
      'title': 'New Challan Generated',
      'body': 'A new challan CHL98765 has been generated for CASE12345.',
      'date': '15 May 2024, 10:30 AM',
      'isRead': false,
    },
    {
      'id': '2',
      'title': 'Case Status Updated',
      'body': 'Your case CASE12344 has been marked as Open.',
      'date': '14 May 2024, 04:20 PM',
      'isRead': false,
    },
    {
      'id': '3',
      'title': 'Withdrawal Approved',
      'body': 'Your withdrawal request for ₹2000 has been approved.',
      'date': '13 May 2024, 02:15 PM',
      'isRead': true,
    },
    {
      'id': '4',
      'title': 'Payment Received',
      'body': 'Payment of ₹1250 received for CHL98760.',
      'date': '10 May 2024, 11:00 AM',
      'isRead': true,
    },
  ];

  final Set<String> _selectedIds = {};
  bool _isSelectionMode = false;

  void _toggleSelection(String id) {
    setState(() {
      if (_selectedIds.contains(id)) {
        _selectedIds.remove(id);
      } else {
        _selectedIds.add(id);
      }
      _isSelectionMode = _selectedIds.isNotEmpty;
    });
  }

  void _selectAll() {
    setState(() {
      if (_selectedIds.length == _notifications.length) {
        _selectedIds.clear();
        _isSelectionMode = false;
      } else {
        _selectedIds.addAll(_notifications.map((n) => n['id'] as String));
        _isSelectionMode = true;
      }
    });
  }

  void _deleteSelected() {
    setState(() {
      _notifications.removeWhere((n) => _selectedIds.contains(n['id']));
      _selectedIds.clear();
      _isSelectionMode = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Notifications deleted')),
    );
  }

  void _markSelectedAsRead() {
    setState(() {
      for (var n in _notifications) {
        if (_selectedIds.contains(n['id'])) {
          n['isRead'] = true;
        }
      }
      _selectedIds.clear();
      _isSelectionMode = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: _isSelectionMode
            ? IconButton(
                icon: const Icon(Icons.close),
                onPressed: () {
                  setState(() {
                    _selectedIds.clear();
                    _isSelectionMode = false;
                  });
                },
              )
            : const BackButton(),
        title: Text(
          _isSelectionMode ? '${_selectedIds.length} Selected' : 'Notifications',
        ),
        actions: _isSelectionMode
            ? [
                IconButton(
                  icon: const Icon(Icons.select_all),
                  onPressed: _selectAll,
                  tooltip: 'Select All',
                ),
                IconButton(
                  icon: const Icon(Icons.mark_email_read_outlined),
                  onPressed: _markSelectedAsRead,
                  tooltip: 'Mark as Read',
                ),
                IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: _deleteSelected,
                  tooltip: 'Delete',
                ),
              ]
            : [
                IconButton(
                  icon: const Icon(Icons.checklist),
                  onPressed: _selectAll,
                  tooltip: 'Select Mode',
                ),
              ],
      ),
      body: _notifications.isEmpty
          ? Center(
              child: Text(
                'No notifications available.',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            )
          : ListView.separated(
              itemCount: _notifications.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final notification = _notifications[index];
                final id = notification['id'] as String;
                final isSelected = _selectedIds.contains(id);
                final isRead = notification['isRead'] as bool;

                return Container(
                  color: isSelected
                      ? AppColors.primary.withValues(alpha: 0.1)
                      : (isRead ? AppColors.surface : AppColors.primary.withValues(alpha: 0.03)),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    selected: isSelected,
                    onLongPress: () => _toggleSelection(id),
                    onTap: () {
                      if (_isSelectionMode) {
                        _toggleSelection(id);
                      } else {
                        setState(() => notification['isRead'] = true);
                        // Navigate or show details
                      }
                    },
                    leading: _isSelectionMode
                        ? Checkbox(
                            value: isSelected,
                            onChanged: (val) => _toggleSelection(id),
                            activeColor: AppColors.primary,
                          )
                        : Container(
                            width: 10,
                            height: 10,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: isRead ? Colors.transparent : AppColors.primary,
                            ),
                          ),
                    title: Text(
                      notification['title'],
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: isRead ? FontWeight.normal : FontWeight.bold,
                          ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text(
                          notification['body'],
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          notification['date'],
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
