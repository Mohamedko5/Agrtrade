import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_breakpoints.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/models/customer_model.dart';
import '../../../core/services/providers.dart';
import '../../../core/widgets/invoice_summary_widget.dart';
import '../../../core/widgets/section_header.dart';
import '../../../shared/widgets/responsive_scaffold.dart';

class AdminCustomersScreen extends ConsumerWidget {
  const AdminCustomersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final customers = ref.watch(customersProvider);
    final orders = ref.watch(ordersProvider);
    final invoices = ref.watch(invoicesProvider);
    final isMobile = MediaQuery.sizeOf(context).width < AppBreakpoints.mobile;

    return ResponsiveScaffold.admin(
      title: 'Customer Management',
      currentRoute: '/admin/customers',
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SectionHeader(
              title: 'Customers',
              subtitle: 'Profiles with recent orders and invoice snapshots.',
            ),
            const SizedBox(height: AppSpacing.lg),
            if (isMobile)
              Column(
                children: [
                  for (final customer in customers) ...[
                    _CustomerCard(customer: customer, ordersCount: orders.length),
                    const SizedBox(height: AppSpacing.lg),
                  ],
                ],
              )
            else
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        for (final customer in customers) ...[
                          _CustomerCard(customer: customer, ordersCount: orders.length),
                          const SizedBox(height: AppSpacing.lg),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.lg),
                  Expanded(
                    child: Column(
                      children: invoices
                          .take(2)
                          .map(
                            (item) => Padding(
                              padding:
                                  const EdgeInsets.only(bottom: AppSpacing.lg),
                              child: InvoiceSummaryWidget(invoice: item),
                            ),
                          )
                          .toList(),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _CustomerCard extends StatelessWidget {
  const _CustomerCard({
    required this.customer,
    required this.ordersCount,
  });

  final CustomerModel customer;
  final int ordersCount;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(customer.name, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: AppSpacing.xs),
            Text(customer.segment),
            const SizedBox(height: AppSpacing.md),
            Text(customer.email),
            Text(customer.phone),
            Text(customer.location),
            const SizedBox(height: AppSpacing.md),
            Chip(label: Text('${customer.totalOrders} orders')),
            const SizedBox(height: AppSpacing.sm),
            Text('Recent order touchpoints in system: $ordersCount'),
          ],
        ),
      ),
    );
  }
}
