import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_breakpoints.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/models/product_model.dart';
import '../../../core/services/providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/product_card.dart';
import '../../../shared/widgets/responsive_scaffold.dart';

class CustomerProductDetailScreen extends ConsumerWidget {
  const CustomerProductDetailScreen({
    super.key,
    required this.productId,
  });

  final String productId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final product =
        ref.watch(productsProvider).firstWhere((item) => item.id == productId);
    final isMobile = MediaQuery.sizeOf(context).width < AppBreakpoints.mobile;

    return ResponsiveScaffold.customer(
      title: product.name,
      currentRoute: '/customer/products',
      body: SingleChildScrollView(
        child: isMobile
            ? Column(
                children: [
                  ProductCard(product: product),
                  const SizedBox(height: AppSpacing.lg),
                  _Details(product: product),
                ],
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: ProductCard(product: product)),
                  const SizedBox(width: AppSpacing.lg),
                  Expanded(child: _Details(product: product)),
                ],
              ),
      ),
    );
  }
}

class _Details extends ConsumerWidget {
  const _Details({required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(product.name, style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: AppSpacing.sm),
            Text(product.description),
            const SizedBox(height: AppSpacing.lg),
            Text('Category: ${product.category}'),
            Text('Grade: ${product.grade}'),
            Text('Origin: ${product.origin}'),
            Text('Unit price: ${AppFormatters.currency.format(product.price)}'),
            const SizedBox(height: AppSpacing.lg),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () =>
                    ref.read(cartProvider.notifier).addProduct(product),
                icon: const Icon(Icons.shopping_cart_rounded),
                label: const Text('Add to Cart'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
