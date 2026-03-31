import 'package:data_table_2/data_table_2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_breakpoints.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/services/providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/custom_dropdown.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/widgets/section_header.dart';
import '../../../shared/widgets/responsive_scaffold.dart';

class ProductsScreen extends ConsumerStatefulWidget {
  const ProductsScreen({super.key});

  @override
  ConsumerState<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends ConsumerState<ProductsScreen> {
  String filter = 'All';

  @override
  Widget build(BuildContext context) {
    final allProducts = ref.watch(productsProvider);
    final isMobile = MediaQuery.sizeOf(context).width < AppBreakpoints.mobile;
    final products = filter == 'All'
        ? allProducts
        : allProducts.where((product) => product.category == filter).toList();
    final categories = ['All', ...{for (final item in allProducts) item.category}];

    return ResponsiveScaffold.admin(
      title: 'Product Management',
      currentRoute: '/admin/products',
      body: SingleChildScrollView(
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  children: [
                    SectionHeader(
                      title: 'Product Catalog',
                      subtitle:
                          'Search, filter, inspect, and prepare product records.',
                      action: FilledButton.icon(
                        onPressed: () => _showProductForm(context),
                        icon: const Icon(Icons.add_rounded),
                        label: const Text('Add Product'),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    if (isMobile)
                      Column(
                        children: [
                          const CustomTextField(
                            label: 'Search product',
                            hint: 'Search by product name or grade',
                            prefixIcon: Icons.search_rounded,
                          ),
                          const SizedBox(height: AppSpacing.md),
                          CustomDropdown<String>(
                            label: 'Category',
                            value: filter,
                            items: categories
                                .map(
                                  (item) => DropdownMenuItem(
                                    value: item,
                                    child: Text(item),
                                  ),
                                )
                                .toList(),
                            onChanged: (value) =>
                                setState(() => filter = value ?? 'All'),
                          ),
                        ],
                      )
                    else
                      Row(
                        children: [
                          const Expanded(
                            flex: 2,
                            child: CustomTextField(
                              label: 'Search product',
                              hint: 'Search by product name or grade',
                              prefixIcon: Icons.search_rounded,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: CustomDropdown<String>(
                              label: 'Category',
                              value: filter,
                              items: categories
                                  .map(
                                    (item) => DropdownMenuItem(
                                      value: item,
                                      child: Text(item),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (value) =>
                                  setState(() => filter = value ?? 'All'),
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            SizedBox(
              height: 520,
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: DataTable2(
                    columnSpacing: 12,
                    horizontalMargin: 12,
                    columns: const [
                      DataColumn2(label: Text('Product'), size: ColumnSize.L),
                      DataColumn(label: Text('Category')),
                      DataColumn(label: Text('Warehouse')),
                      DataColumn(label: Text('Price')),
                      DataColumn(label: Text('Quantity')),
                      DataColumn(label: Text('Status')),
                    ],
                    rows: [
                      for (final product in products)
                        DataRow(
                          onSelectChanged: (_) =>
                              context.go('/admin/products/${product.id}'),
                          cells: [
                            DataCell(Text(product.name)),
                            DataCell(Text(product.category)),
                            DataCell(Text(product.warehouseId.toUpperCase())),
                            DataCell(
                              Text(AppFormatters.currency.format(product.price)),
                            ),
                            DataCell(
                              Text(
                                '${product.quantity.toStringAsFixed(0)} ${product.unit}',
                              ),
                            ),
                            DataCell(Chip(label: Text(product.status))),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showProductForm(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          left: AppSpacing.lg,
          right: AppSpacing.lg,
          top: AppSpacing.lg,
          bottom: MediaQuery.viewInsetsOf(context).bottom + AppSpacing.lg,
        ),
        child: const SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomTextField(label: 'Product Name'),
              SizedBox(height: AppSpacing.md),
              CustomTextField(label: 'Category'),
              SizedBox(height: AppSpacing.md),
              CustomTextField(label: 'Price'),
              SizedBox(height: AppSpacing.md),
              CustomTextField(label: 'Quantity'),
              SizedBox(height: AppSpacing.md),
              CustomTextField(label: 'Description', maxLines: 3),
            ],
          ),
        ),
      ),
    );
  }
}
