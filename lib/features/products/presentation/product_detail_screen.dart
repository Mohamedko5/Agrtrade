import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_breakpoints.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/models/product_model.dart';
import '../../../core/services/providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/widgets/product_card.dart';
import '../../../core/widgets/section_header.dart';
import '../../../shared/widgets/responsive_scaffold.dart';

class ProductDetailScreen extends ConsumerWidget {
  const ProductDetailScreen({
    super.key,
    required this.productId,
  });

  final String productId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products = ref.watch(productsProvider);
    final product = products.firstWhere((item) => item.id == productId);
    final isMobile = MediaQuery.sizeOf(context).width < AppBreakpoints.mobile;

    return ResponsiveScaffold.admin(
      title: product.name,
      currentRoute: '/admin/products',
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SectionHeader(
              title: 'Product Details',
              subtitle:
                  'Review stock quality, pricing, and warehouse assignment.',
            ),
            const SizedBox(height: AppSpacing.lg),
            if (isMobile)
              Column(
                children: [
                  ProductCard(product: product),
                  const SizedBox(height: AppSpacing.lg),
                  _ProductEditor(product: product),
                ],
              )
            else
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: ProductCard(product: product)),
                  const SizedBox(width: AppSpacing.lg),
                  Expanded(child: _ProductEditor(product: product)),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _ProductEditor extends StatelessWidget {
  const _ProductEditor({required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Edit Product', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: AppSpacing.lg),
            CustomTextField(label: 'Product Name', hint: product.name),
            const SizedBox(height: AppSpacing.md),
            CustomTextField(label: 'Category', hint: product.category),
            const SizedBox(height: AppSpacing.md),
            CustomTextField(
              label: 'Current Price',
              hint: AppFormatters.currency.format(product.price),
            ),
            const SizedBox(height: AppSpacing.md),
            CustomTextField(label: 'Quality Grade', hint: product.grade),
            const SizedBox(height: AppSpacing.md),
            CustomTextField(
              label: 'Warehouse Assignment',
              hint: product.warehouseId,
            ),
            const SizedBox(height: AppSpacing.md),
            CustomTextField(
              label: 'Description',
              hint: product.description,
              maxLines: 4,
            ),
            const SizedBox(height: AppSpacing.lg),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {},
                child: const Text('Save Demo Changes'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
