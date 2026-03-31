import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/services/providers.dart';
import '../../../core/widgets/invoice_summary_widget.dart';
import '../../../shared/widgets/responsive_scaffold.dart';

class CustomerInvoicesScreen extends ConsumerWidget {
  const CustomerInvoicesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final invoices = ref.watch(invoicesProvider);

    return ResponsiveScaffold.customer(
      title: 'Invoice History',
      currentRoute: '/customer/profile',
      body: ListView.separated(
        itemCount: invoices.length,
        separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.lg),
        itemBuilder: (context, index) =>
            InvoiceSummaryWidget(invoice: invoices[index]),
      ),
    );
  }
}
