import 'package:data_table_2/data_table_2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/constants/app_breakpoints.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/services/providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/summary_stat_card.dart';
import '../../../shared/widgets/responsive_scaffold.dart';

class FinanceScreen extends ConsumerWidget {
  const FinanceScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final finance = ref.watch(financeProvider);
    final income = finance
        .where((item) => item.type == 'Income')
        .fold<double>(0, (sum, item) => sum + item.amount);
    final expenses = finance
        .where((item) => item.type == 'Expense')
        .fold<double>(0, (sum, item) => sum + item.amount);
    final isMobile = MediaQuery.sizeOf(context).width < AppBreakpoints.mobile;

    return ResponsiveScaffold.admin(
      title: 'Finance Tracking',
      currentRoute: '/admin/finance',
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
                  title: 'Income',
                  value: AppFormatters.compactCurrency.format(income),
                  icon: Icons.payments_rounded,
                  accent: AppColors.success,
                ),
                SummaryStatCard(
                  title: 'Expenses',
                  value: AppFormatters.compactCurrency.format(expenses),
                  icon: Icons.money_off_csred_rounded,
                  accent: AppColors.warning,
                ),
                SummaryStatCard(
                  title: 'Profit / Loss',
                  value: AppFormatters.compactCurrency.format(income - expenses),
                  icon: Icons.balance_rounded,
                  accent: AppColors.primary,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xl),
            if (isMobile)
              const Column(
                children: [
                  _FinanceForm(title: 'Add Income'),
                  SizedBox(height: AppSpacing.lg),
                  _FinanceForm(title: 'Add Expense'),
                ],
              )
            else
              const Row(
                children: [
                  Expanded(child: _FinanceForm(title: 'Add Income')),
                  SizedBox(width: AppSpacing.lg),
                  Expanded(child: _FinanceForm(title: 'Add Expense')),
                ],
              ),
            const SizedBox(height: AppSpacing.xl),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionHeader(
                      title: 'Transaction History',
                      subtitle:
                          'Daily financial records with category filters and references.',
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    SizedBox(
                      height: 420,
                      child: DataTable2(
                        columns: const [
                          DataColumn(label: Text('Title')),
                          DataColumn(label: Text('Category')),
                          DataColumn(label: Text('Type')),
                          DataColumn(label: Text('Amount')),
                          DataColumn(label: Text('Method')),
                          DataColumn(label: Text('Date')),
                        ],
                        rows: [
                          for (final item in finance)
                            DataRow(
                              cells: [
                                DataCell(Text(item.title)),
                                DataCell(Text(item.category)),
                                DataCell(Chip(label: Text(item.type))),
                                DataCell(
                                  Text(AppFormatters.currency.format(item.amount)),
                                ),
                                DataCell(Text(item.method)),
                                DataCell(Text(AppFormatters.date.format(item.date))),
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

class _FinanceForm extends StatelessWidget {
  const _FinanceForm({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: AppSpacing.lg),
            const CustomTextField(label: 'Title'),
            const SizedBox(height: AppSpacing.md),
            const CustomTextField(label: 'Category'),
            const SizedBox(height: AppSpacing.md),
            const CustomTextField(label: 'Amount'),
            const SizedBox(height: AppSpacing.md),
            const CustomTextField(label: 'Reference'),
            const SizedBox(height: AppSpacing.lg),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {},
                child: Text('Save $title'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
