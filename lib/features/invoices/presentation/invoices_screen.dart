import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_breakpoints.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/services/providers.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/widgets/invoice_summary_widget.dart';
import '../../../core/widgets/section_header.dart';
import '../../../shared/widgets/responsive_scaffold.dart';

class InvoicesScreen extends ConsumerWidget {
  const InvoicesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final invoices = ref.watch(invoicesProvider);
    final isMobile = MediaQuery.sizeOf(context).width < AppBreakpoints.mobile;

    return ResponsiveScaffold.admin(
      title: 'Invoice Management',
      currentRoute: '/admin/invoices',
      body: SingleChildScrollView(
        child: Column(
          children: [
            SectionHeader(
              title: 'Invoices & Tax Calculation',
              subtitle:
                  'Preview invoice status, totals, and create new billing records.',
              action: FilledButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.post_add_rounded),
                label: const Text('Create Invoice'),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            if (isMobile)
              Column(
                children: [
                  for (final invoice in invoices) ...[
                    InvoiceSummaryWidget(invoice: invoice),
                    const SizedBox(height: AppSpacing.lg),
                  ],
                  const _CreateInvoiceForm(),
                ],
              )
            else
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 3,
                    child: Wrap(
                      spacing: AppSpacing.lg,
                      runSpacing: AppSpacing.lg,
                      children: [
                        for (final invoice in invoices)
                          SizedBox(
                            width: 320,
                            child: InvoiceSummaryWidget(invoice: invoice),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.lg),
                  const Expanded(child: _CreateInvoiceForm()),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _CreateInvoiceForm extends StatelessWidget {
  const _CreateInvoiceForm();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Create Invoice',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: AppSpacing.lg),
            const CustomTextField(label: 'Customer Name'),
            const SizedBox(height: AppSpacing.md),
            const CustomTextField(label: 'Invoice Items'),
            const SizedBox(height: AppSpacing.md),
            const CustomTextField(label: 'Subtotal'),
            const SizedBox(height: AppSpacing.md),
            const CustomTextField(label: 'Tax Rate', hint: '5%'),
            const SizedBox(height: AppSpacing.md),
            const CustomTextField(label: 'Total'),
            const SizedBox(height: AppSpacing.lg),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {},
                child: const Text('Generate Demo Invoice'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
