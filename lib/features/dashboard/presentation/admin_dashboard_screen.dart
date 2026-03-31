import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/constants/app_breakpoints.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/services/providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/chart_card.dart';
import '../../../core/widgets/order_status_chip.dart';
import '../../../core/widgets/product_card.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/summary_stat_card.dart';
import '../../../shared/widgets/responsive_scaffold.dart';

class AdminDashboardScreen extends ConsumerWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summary = ref.watch(dashboardSummaryProvider);
    final products = ref.watch(productsProvider);
    final warehouses = ref.watch(warehousesProvider);
    final finance = ref.watch(financeProvider);
    final predictions = ref.watch(predictionsProvider);
    final isMobile = MediaQuery.sizeOf(context).width < AppBreakpoints.mobile;

    return ResponsiveScaffold.admin(
      title: 'Admin Dashboard',
      currentRoute: '/admin/dashboard',
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: isMobile ? 1 : 3,
              crossAxisSpacing: AppSpacing.lg,
              mainAxisSpacing: AppSpacing.lg,
              childAspectRatio: isMobile ? 2.2 : 1.5,
              children: [
                SummaryStatCard(
                  title: 'Total Products',
                  value: summary.totalProducts.toString(),
                  icon: Icons.inventory_2_rounded,
                  accent: AppColors.primary,
                ),
                SummaryStatCard(
                  title: 'Warehouses',
                  value: summary.totalWarehouses.toString(),
                  icon: Icons.warehouse_rounded,
                  accent: AppColors.info,
                ),
                SummaryStatCard(
                  title: 'Total Stock',
                  value: '${summary.totalStock.toStringAsFixed(0)} bags',
                  icon: Icons.scale_rounded,
                  accent: AppColors.secondary,
                ),
                SummaryStatCard(
                  title: 'Daily Sales',
                  value: AppFormatters.compactCurrency.format(summary.dailySales),
                  icon: Icons.trending_up_rounded,
                  accent: AppColors.success,
                ),
                SummaryStatCard(
                  title: 'Daily Expenses',
                  value: AppFormatters.compactCurrency.format(summary.dailyExpenses),
                  icon: Icons.trending_down_rounded,
                  accent: AppColors.warning,
                ),
                SummaryStatCard(
                  title: 'Profit Overview',
                  value: AppFormatters.compactCurrency.format(summary.profit),
                  icon: Icons.savings_rounded,
                  accent: AppColors.tertiary,
                  trailing: '+12.8%',
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xl),
            SectionHeader(
              title: 'Operational Intelligence',
              subtitle:
                  'Live market and warehouse snapshots for management decisions.',
              action: FilledButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.add_rounded),
                label: const Text('Quick Actions'),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: isMobile ? 1 : 2,
              crossAxisSpacing: AppSpacing.lg,
              mainAxisSpacing: AppSpacing.lg,
              childAspectRatio: 1.35,
              children: [
                ChartCard(
                  title: 'Global Price Trend',
                  subtitle: 'Historical to projected crop pricing',
                  child: LineChart(
                    LineChartData(
                      gridData: const FlGridData(show: false),
                      borderData: FlBorderData(show: false),
                      titlesData: const FlTitlesData(show: false),
                      lineBarsData: predictions.take(2).map((prediction) {
                        final values = [
                          ...prediction.historical,
                          ...prediction.predicted,
                        ];
                        return LineChartBarData(
                          isCurved: true,
                          barWidth: 3,
                          color: prediction.crop == 'Sesame'
                              ? AppColors.primary
                              : AppColors.info,
                          spots: [
                            for (var i = 0; i < values.length; i++)
                              FlSpot(i.toDouble(), values[i]),
                          ],
                        );
                      }).toList(),
                    ),
                  ),
                ),
                ChartCard(
                  title: 'Warehouse Stock',
                  subtitle: 'Capacity usage by location',
                  child: BarChart(
                    BarChartData(
                      gridData: const FlGridData(show: false),
                      borderData: FlBorderData(show: false),
                      titlesData: const FlTitlesData(show: false),
                      barGroups: [
                        for (var i = 0; i < warehouses.length; i++)
                          BarChartGroupData(
                            x: i,
                            barRods: [
                              BarChartRodData(
                                toY: warehouses[i].usedCapacity,
                                borderRadius: BorderRadius.circular(8),
                                color: AppColors.secondary,
                                width: 26,
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xl),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: isMobile ? 1 : 2,
              crossAxisSpacing: AppSpacing.lg,
              mainAxisSpacing: AppSpacing.lg,
              childAspectRatio: isMobile ? 1.25 : 1.55,
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Recent Transactions',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Expanded(
                          child: ListView.separated(
                            itemCount: 5,
                            itemBuilder: (context, index) {
                              final item = finance[index];
                              return ListTile(
                                contentPadding: EdgeInsets.zero,
                                leading: CircleAvatar(
                                  backgroundColor: item.type == 'Income'
                                      ? AppColors.success.withValues(alpha: 0.12)
                                      : AppColors.warning.withValues(alpha: 0.12),
                                  child: Icon(
                                    item.type == 'Income'
                                        ? Icons.arrow_downward_rounded
                                        : Icons.arrow_upward_rounded,
                                    color: item.type == 'Income'
                                        ? AppColors.success
                                        : AppColors.warning,
                                  ),
                                ),
                                title: Text(item.title),
                                subtitle: Text(item.reference),
                                trailing: Text(
                                  AppFormatters.currency.format(item.amount),
                                ),
                              );
                            },
                            separatorBuilder: (_, _) => const Divider(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Low Stock Alerts',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        for (final product
                            in products.where((item) => item.quantity < 100).take(4))
                          Padding(
                            padding:
                                const EdgeInsets.only(bottom: AppSpacing.md),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(product.name),
                                      Text(
                                        '${product.quantity.toStringAsFixed(0)} ${product.unit}',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium,
                                      ),
                                    ],
                                  ),
                                ),
                                OrderStatusChip(status: product.status),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xl),
            SectionHeader(
              title: 'Featured Commodities',
              subtitle: 'Fast access to high-impact product cards',
            ),
            const SizedBox(height: AppSpacing.lg),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 4,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: isMobile ? 1 : 4,
                crossAxisSpacing: AppSpacing.lg,
                mainAxisSpacing: AppSpacing.lg,
                childAspectRatio: 0.95,
              ),
              itemBuilder: (context, index) =>
                  ProductCard(product: products[index]),
            ),
          ],
        ),
      ),
    );
  }
}
