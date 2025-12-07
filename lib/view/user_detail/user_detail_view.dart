import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'user_detail_view_controller.dart';

class UserDetailView extends GetView<UserDetailController> {
  const UserDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final user = controller.user;

    return Scaffold(
      appBar: AppBar(title: Text('${user.firstName} ${user.lastName}')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: CircleAvatar(
                radius: 44,
                backgroundImage: NetworkImage(user.avatar),
              ),
            ),
            const SizedBox(height: 24),

            Text('Full name', style: Theme.of(context).textTheme.labelMedium),
            Text(
              '${user.firstName} ${user.lastName}',
              style: Theme.of(context).textTheme.titleMedium,
            ),

            const SizedBox(height: 16),

            Text('Email', style: Theme.of(context).textTheme.labelMedium),
            Text(user.email, style: Theme.of(context).textTheme.bodyLarge),

            const SizedBox(height: 16),

            Text(
              'User ID: ${user.id}',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
