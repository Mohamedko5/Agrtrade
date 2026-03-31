import 'package:flutter/material.dart';

import '../constants/app_spacing.dart';
import '../models/invoice_model.dart';
import '../utils/formatters.dart';

class InvoiceSummaryWidget extends StatelessWidget {
  const InvoiceSummaryWidget({
    super.key,
    required this.invoice,
  });

  final InvoiceModel invoice;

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
                Text(invoice.id, style: Theme.of(context).textTheme.titleMedium),
                const Spacer(),
                Chip(label: Text(invoice.status)),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(invoice.customerName),
            const SizedBox(height: AppSpacing.md),
            _row('Subtotal', AppFormatters.currency.format(invoice.subtotal)),
            _row('Tax', '${(invoice.taxRate * 100).toStringAsFixed(0)}%'),
            _row('Total', AppFormatters.currency.format(invoice.total), bold: true),
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          Text(
            value,
            style: TextStyle(fontWeight: bold ? FontWeight.w700 : FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
