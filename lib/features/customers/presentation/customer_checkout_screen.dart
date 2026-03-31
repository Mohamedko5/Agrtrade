import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/services/providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../shared/widgets/responsive_scaffold.dart';

class CustomerCheckoutScreen extends ConsumerStatefulWidget {
  const CustomerCheckoutScreen({super.key});

  @override
  ConsumerState<CustomerCheckoutScreen> createState() =>
      _CustomerCheckoutScreenState();
}

class _CustomerCheckoutScreenState
    extends ConsumerState<CustomerCheckoutScreen> {
  bool placed = false;

  @override
  Widget build(BuildContext context) {
    final cart = ref.watch(cartProvider);
    final subtotal = cart.fold<double>(0, (sum, item) => sum + item.total);
    final tax = subtotal * 0.05;
    final total = subtotal + tax;

    return ResponsiveScaffold.customer(
      title: 'Checkout',
      currentRoute: '/customer/cart',
      body: placed
          ? Center(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.check_circle_rounded, size: 64),
                      const SizedBox(height: AppSpacing.lg),
                      Text(
                        'Order placed successfully',
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      const Text(
                        'Your demo order has been recorded locally.',
                      ),
                    ],
                  ),
                ),
              ),
            )
          : SingleChildScrollView(
              child: Column(
                children: [
                  const Card(
                    child: Padding(
                      padding: EdgeInsets.all(AppSpacing.lg),
                      child: Column(
                        children: [
                          CustomTextField(label: 'Delivery Address', maxLines: 3),
                          SizedBox(height: AppSpacing.md),
                          CustomTextField(label: 'Contact Number'),
                          SizedBox(height: AppSpacing.md),
                          CustomTextField(
                            label: 'Payment Method',
                            hint: 'Cash / Bank / Mobile Money',
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Order Summary',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: AppSpacing.lg),
                          for (final line in cart)
                            ListTile(
                              contentPadding: EdgeInsets.zero,
                              title: Text(line.product.name),
                              trailing:
                                  Text(AppFormatters.currency.format(line.total)),
                            ),
                          const Divider(),
                          _row('Subtotal', AppFormatters.currency.format(subtotal)),
                          _row('Tax', AppFormatters.currency.format(tax)),
                          _row('Total', AppFormatters.currency.format(total),
                              bold: true),
                          const SizedBox(height: AppSpacing.lg),
                          SizedBox(
                            width: double.infinity,
                            child: FilledButton(
                              onPressed: () {
                                ref.read(cartProvider.notifier).clear();
                                setState(() => placed = true);
                              },
                              child: const Text('Place Order'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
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
