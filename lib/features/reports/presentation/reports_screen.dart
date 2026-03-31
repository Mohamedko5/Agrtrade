import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_breakpoints.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/services/providers.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/summary_stat_card.dart';
import '../../../shared/widgets/responsive_scaffold.dart';

class ReportsScreen extends ConsumerWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summary = ref.watch(dashboardSummaryProvider);
    final isMobile = MediaQuery.sizeOf(context).width < AppBreakpoints.mobile;

    return ResponsiveScaffold.admin(
      title: 'Reports & KPIs',
      currentRoute: '/admin/reports',
      body: SingleChildScrollView(
        child: Column(
          children: [
            SectionHeader(
              title: 'Performance Reports',
              subtitle: 'Executive summaries for sales, finance, and inventory.',
              action: Wrap(
                spacing: AppSpacing.sm,
                children: [
                  OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.picture_as_pdf_rounded),
                    label: const Text('Export PDF'),
                  ),
                  FilledButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.table_chart_rounded),
                    label: const Text('Export Excel'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: isMobile ? 1 : 3,
              crossAxisSpacing: AppSpacing.lg,
              mainAxisSpacing: AppSpacing.lg,
              childAspectRatio: isMobile ? 2.2 : 1.45,
              children: [
                SummaryStatCard(
                  title: 'Sales KPI',
                  value: summary.dailySales.toStringAsFixed(0),
                  icon: Icons.trending_up_rounded,
                  accent: Theme.of(context).colorScheme.primary,
                ),
                SummaryStatCard(
                  title: 'Finance KPI',
                  value: summary.profit.toStringAsFixed(0),
                  icon: Icons.account_balance_rounded,
                  accent: Theme.of(context).colorScheme.secondary,
                ),
                SummaryStatCard(
                  title: 'Inventory KPI',
                  value: summary.totalStock.toStringAsFixed(0),
                  icon: Icons.inventory_rounded,
                  accent: Theme.of(context).colorScheme.tertiary,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xl),
            for (final section in const [
              'Sales Report',
              'Finance Report',
              'Inventory Report',
            ]) ...[
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        section,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      const Text(
                        'This demo section presents filtered metrics, charts, and downloadable report actions prepared for a backend-enabled version.',
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
            ],
          ],
        ),
      ),
    );
  }
}
