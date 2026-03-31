import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/services/providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../shared/widgets/responsive_scaffold.dart';

class CustomerCartScreen extends ConsumerWidget {
  const CustomerCartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartProvider);
    final subtotal = cart.fold<double>(0, (sum, item) => sum + item.total);
    final tax = subtotal * 0.05;
    final total = subtotal + tax;

    return ResponsiveScaffold.customer(
      title: 'Cart',
      currentRoute: '/customer/cart',
      body: cart.isEmpty
          ? const AppEmptyState(
              title: 'Your cart is empty',
              message:
                  'Add products from the catalog to prepare a demo checkout.',
              icon: Icons.shopping_cart_outlined,
            )
          : ListView(
              children: [
                for (final line in cart) ...[
                  Card(
                    child: ListTile(
                      title: Text(line.product.name),
                      subtitle:
                          Text(AppFormatters.currency.format(line.product.price)),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            onPressed: () => ref
                                .read(cartProvider.notifier)
                                .updateQuantity(
                                  line.product.id,
                                  line.quantity - 1,
                                ),
                            icon: const Icon(
                              Icons.remove_circle_outline_rounded,
                            ),
                          ),
                          Text(line.quantity.toString()),
                          IconButton(
                            onPressed: () => ref
                                .read(cartProvider.notifier)
                                .updateQuantity(
                                  line.product.id,
                                  line.quantity + 1,
                                ),
                            icon: const Icon(
                              Icons.add_circle_outline_rounded,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                ],
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _row('Subtotal', AppFormatters.currency.format(subtotal)),
                        _row('Tax', AppFormatters.currency.format(tax)),
                        _row('Total', AppFormatters.currency.format(total),
                            bold: true),
                        const SizedBox(height: AppSpacing.lg),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton(
                            onPressed: () => context.go('/customer/checkout'),
                            child: const Text('Proceed to Checkout'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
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
