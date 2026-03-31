import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_breakpoints.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/services/providers.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/widgets/product_card.dart';
import '../../../core/widgets/section_header.dart';
import '../../../shared/widgets/responsive_scaffold.dart';

class CustomerProductsScreen extends ConsumerStatefulWidget {
  const CustomerProductsScreen({super.key});

  @override
  ConsumerState<CustomerProductsScreen> createState() =>
      _CustomerProductsScreenState();
}

class _CustomerProductsScreenState
    extends ConsumerState<CustomerProductsScreen> {
  bool grid = true;

  @override
  Widget build(BuildContext context) {
    final products = ref.watch(productsProvider);
    final isMobile = MediaQuery.sizeOf(context).width < AppBreakpoints.mobile;

    return ResponsiveScaffold.customer(
      title: 'Product Catalog',
      currentRoute: '/customer/products',
      body: SingleChildScrollView(
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  children: [
                    SectionHeader(
                      title: 'Find Your Crop',
                      subtitle:
                          'Search products, switch layouts, and compare options.',
                      action: SegmentedButton<bool>(
                        segments: const [
                          ButtonSegment(
                            value: true,
                            icon: Icon(Icons.grid_view_rounded),
                            label: Text('Grid'),
                          ),
                          ButtonSegment(
                            value: false,
                            icon: Icon(Icons.view_list_rounded),
                            label: Text('List'),
                          ),
                        ],
                        selected: {grid},
                        onSelectionChanged: (value) =>
                            setState(() => grid = value.first),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    const CustomTextField(
                      label: 'Search catalog',
                      hint: 'Sesame, corn, wheat...',
                      prefixIcon: Icons.search_rounded,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            if (grid)
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: products.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: isMobile ? 1 : 2,
                  crossAxisSpacing: AppSpacing.lg,
                  mainAxisSpacing: AppSpacing.lg,
                  childAspectRatio: 1.05,
                ),
                itemBuilder: (context, index) => ProductCard(
                  product: products[index],
                  onTap: () => context.go('/customer/products/${products[index].id}'),
                  footer: Row(
                    children: [
                      Expanded(child: Chip(label: Text(products[index].category))),
                      IconButton(
                        onPressed: () => ref
                            .read(cartProvider.notifier)
                            .addProduct(products[index]),
                        icon: const Icon(Icons.add_shopping_cart_rounded),
                      ),
                    ],
                  ),
                ),
              )
            else
              Column(
                children: [
                  for (final product in products) ...[
                    Card(
                      child: ListTile(
                        onTap: () => context.go('/customer/products/${product.id}'),
                        title: Text(product.name),
                        subtitle: Text(product.description),
                        trailing: IconButton(
                          onPressed: () =>
                              ref.read(cartProvider.notifier).addProduct(product),
                          icon: const Icon(Icons.add_shopping_cart_rounded),
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                  ],
                ],
              ),
          ],
        ),
      ),
    );
  }
}
