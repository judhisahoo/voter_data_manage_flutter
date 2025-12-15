import 'package:flutter/material.dart';

class RecentActivityList extends StatelessWidget {
  const RecentActivityList({super.key});

  @override
  Widget build(BuildContext context) {
    // Placeholder data - this would come from a BLoC in a real app
    final activities = [
      {
        'icon': Icons.search,
        'title': 'Searched for voters in Delhi',
        'timestamp': '12/14/2025, 11:12:43 PM',
      },
      {
        'icon': Icons.person_add,
        'title': 'Added new user: admin@example.com',
        'timestamp': '12/14/2025, 10:12:43 PM',
      },
      {
        'icon': Icons.security,
        'title': 'Password changed',
        'timestamp': '12/13/2025, 11:12:43 PM',
      },
      {
        'icon': Icons.storage,
        'title': 'Updated voter database',
        'timestamp': '12/12/2025, 11:12:43 PM',
      },
    ];

    return Card(
      elevation: 2.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Recent Activity',
              style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16.0),
            ...activities.map((activity) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.grey[200],
                      child: Icon(
                        activity['icon'] as IconData?,
                        size: 20,
                        color: Colors.grey[800],
                      ),
                    ),
                    const SizedBox(width: 16.0),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            activity['title'] as String,
                            style: const TextStyle(fontWeight: FontWeight.w500),
                          ),
                          const SizedBox(height: 4.0),
                          Text(
                            activity['timestamp'] as String,
                            style: TextStyle(
                              fontSize: 12.0,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}
