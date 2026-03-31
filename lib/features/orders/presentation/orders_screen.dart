import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_breakpoints.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/models/order_model.dart';
import '../../../core/services/providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/order_status_chip.dart';
import '../../../core/widgets/section_header.dart';
import '../../../shared/widgets/responsive_scaffold.dart';

class OrdersScreen extends ConsumerWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orders = ref.watch(ordersProvider);
    final isMobile = MediaQuery.sizeOf(context).width < AppBreakpoints.mobile;

    return ResponsiveScaffold.admin(
      title: 'Orders & Sales',
      currentRoute: '/admin/orders',
      body: ListView(
        children: [
          const SectionHeader(
            title: 'Sales Orders',
            subtitle:
                'Track order status timeline, value, and customer activity.',
          ),
          const SizedBox(height: AppSpacing.lg),
          if (isMobile)
            for (final order in orders) ...[
              _OrderTile(order: order),
              const SizedBox(height: AppSpacing.lg),
            ]
          else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    children: [
                      for (final order in orders) ...[
                        _OrderTile(order: order),
                        const SizedBox(height: AppSpacing.lg),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.lg),
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Order Status Timeline',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: AppSpacing.lg),
                          for (final step in orders.first.trackingSteps)
                            ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: const CircleAvatar(
                                child: Icon(Icons.check_rounded),
                              ),
                              title: Text(step),
                              subtitle: const Text(
                                'Completed in demo workflow',
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class _OrderTile extends StatelessWidget {
  const _OrderTile({required this.order});

  final OrderModel order;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(order.id, style: Theme.of(context).textTheme.titleMedium),
                      Text(order.customerName),
                    ],
                  ),
                ),
                OrderStatusChip(status: order.status),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Text(order.productNames.join(', ')),
            const SizedBox(height: AppSpacing.sm),
            Text(AppFormatters.currency.format(order.total)),
            const SizedBox(height: AppSpacing.sm),
            Text(AppFormatters.date.format(order.date)),
          ],
        ),
      ),
    );
  }
}
