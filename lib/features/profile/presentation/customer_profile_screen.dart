import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/services/providers.dart';
import '../../../shared/widgets/responsive_scaffold.dart';

class CustomerProfileScreen extends ConsumerWidget {
  const CustomerProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authControllerProvider).currentUser;

    return ResponsiveScaffold.customer(
      title: 'Profile',
      currentRoute: '/customer/profile',
      body: ListView(
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 38,
                    child: Icon(Icons.person_rounded, size: 36),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Text(
                    user?.name ?? 'Customer',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(user?.email ?? ''),
                  const SizedBox(height: AppSpacing.xl),
                  const ListTile(
                    leading: Icon(Icons.settings_rounded),
                    title: Text('Settings'),
                    subtitle: Text(
                      'Notifications, delivery preferences, and account options',
                    ),
                  ),
                  const ListTile(
                    leading: Icon(Icons.support_agent_rounded),
                    title: Text('Support'),
                    subtitle: Text('Contact Bayad customer service'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
