import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/services/providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/order_status_chip.dart';
import '../../../shared/widgets/responsive_scaffold.dart';

class CustomerOrdersScreen extends ConsumerWidget {
  const CustomerOrdersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orders = ref.watch(ordersProvider);

    return ResponsiveScaffold.customer(
      title: 'My Orders',
      currentRoute: '/customer/orders',
      body: ListView.separated(
        itemCount: orders.length,
        separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.lg),
        itemBuilder: (context, index) {
          final order = orders[index];
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          order.id,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ),
                      OrderStatusChip(status: order.status),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(order.productNames.join(', ')),
                  const SizedBox(height: AppSpacing.sm),
                  Text(AppFormatters.date.format(order.date)),
                  const SizedBox(height: AppSpacing.lg),
                  Wrap(
                    spacing: AppSpacing.sm,
                    children: [
                      for (final step in order.trackingSteps) Chip(label: Text(step)),
                    ],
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
