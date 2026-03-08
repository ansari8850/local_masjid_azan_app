import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_colors.dart';

class FollowersListScreen extends StatelessWidget {
  const FollowersListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock followers data
    final followers = List.generate(
      20,
      (i) => {
        'name': 'Follower ${i + 1}',
        'email': 'user${i + 1}@email.com',
        'joinedDaysAgo': i * 3 + 1,
      },
    );

    return Scaffold(
      appBar: AppBar(title: Text('Followers (${followers.length})')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: followers.length,
        itemBuilder: (context, index) {
          final f = followers[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                child: Text(
                  (f['name'] as String).substring(0, 1),
                  style: Theme.of(
                    context,
                  ).textTheme.titleMedium?.copyWith(color: AppColors.primary),
                ),
              ),
              title: Text(
                f['name'] as String,
                style: Theme.of(context).textTheme.titleSmall,
              ),
              subtitle: Text(
                f['email'] as String,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              trailing: Text(
                '${f['joinedDaysAgo']}d ago',
                style: Theme.of(context).textTheme.labelSmall,
              ),
            ),
          ).animate().fadeIn(
            duration: 300.ms,
            delay: Duration(milliseconds: index * 50),
          );
        },
      ),
    );
  }
}
