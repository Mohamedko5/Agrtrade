import 'package:data_table_2/data_table_2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/constants/app_breakpoints.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/services/providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/summary_stat_card.dart';
import '../../../shared/widgets/responsive_scaffold.dart';

class InventoryScreen extends ConsumerWidget {
  const InventoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final records = ref.watch(inventoryProvider);
    final products = ref.watch(productsProvider);
    final lowStock = products.where((item) => item.quantity < 100).toList();
    final isMobile = MediaQuery.sizeOf(context).width < AppBreakpoints.mobile;

    return ResponsiveScaffold.admin(
      title: 'Inventory Tracking',
      currentRoute: '/admin/inventory',
      body: SingleChildScrollView(
        child: Column(
          children: [
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: isMobile ? 1 : 3,
              crossAxisSpacing: AppSpacing.lg,
              mainAxisSpacing: AppSpacing.lg,
              childAspectRatio: isMobile ? 2.2 : 1.45,
              children: [
                SummaryStatCard(
                  title: 'Incoming Movements',
                  value: records
                      .where((item) => item.type == 'Incoming')
                      .length
                      .toString(),
                  icon: Icons.call_received_rounded,
                  accent: AppColors.success,
                ),
                SummaryStatCard(
                  title: 'Outgoing Movements',
                  value: records
                      .where((item) => item.type == 'Outgoing')
                      .length
                      .toString(),
                  icon: Icons.call_made_rounded,
                  accent: AppColors.warning,
                ),
                SummaryStatCard(
                  title: 'Transfers',
                  value: records
                      .where((item) => item.type == 'Transfer')
                      .length
                      .toString(),
                  icon: Icons.compare_arrows_rounded,
                  accent: AppColors.info,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xl),
            const SectionHeader(
              title: 'Low Stock Warnings',
              subtitle: 'Products that need replenishment planning.',
            ),
            const SizedBox(height: AppSpacing.lg),
            Wrap(
              spacing: AppSpacing.lg,
              runSpacing: AppSpacing.lg,
              children: [
                for (final product in lowStock)
                  SizedBox(
                    width: isMobile ? double.infinity : 280,
                    child: Card(
                      child: ListTile(
                        title: Text(product.name),
                        subtitle: Text(
                          '${product.quantity.toStringAsFixed(0)} ${product.unit} left',
                        ),
                        trailing: Chip(label: Text(product.status)),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.xl),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Stock Movement History',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    SizedBox(
                      height: 420,
                      child: DataTable2(
                        columns: const [
                          DataColumn(label: Text('Product')),
                          DataColumn(label: Text('Warehouse')),
                          DataColumn(label: Text('Type')),
                          DataColumn(label: Text('Qty')),
                          DataColumn(label: Text('Date')),
                          DataColumn(label: Text('Reference')),
                        ],
                        rows: [
                          for (final record in records)
                            DataRow(
                              cells: [
                                DataCell(Text(record.productName)),
                                DataCell(Text(record.warehouseName)),
                                DataCell(Chip(label: Text(record.type))),
                                DataCell(Text(record.quantity.toStringAsFixed(0))),
                                DataCell(
                                  Text(AppFormatters.date.format(record.date)),
                                ),
                                DataCell(Text(record.reference)),
                              ],
                            ),
                        ],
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
}
