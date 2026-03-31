import 'package:data_table_2/data_table_2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_breakpoints.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/services/providers.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/warehouse_card.dart';
import '../../../shared/widgets/responsive_scaffold.dart';

class WarehousesScreen extends ConsumerWidget {
  const WarehousesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final warehouses = ref.watch(warehousesProvider);
    final isMobile = MediaQuery.sizeOf(context).width < AppBreakpoints.mobile;

    return ResponsiveScaffold.admin(
      title: 'Warehouse Management',
      currentRoute: '/admin/warehouses',
      body: SingleChildScrollView(
        child: Column(
          children: [
            SectionHeader(
              title: 'Warehouse Capacity & Transfers',
              subtitle:
                  'Track storage performance across multiple locations.',
              action: FilledButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.add_business_rounded),
                label: const Text('Add Warehouse'),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: warehouses.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: isMobile ? 1 : 3,
                crossAxisSpacing: AppSpacing.lg,
                mainAxisSpacing: AppSpacing.lg,
                childAspectRatio: 1.15,
              ),
              itemBuilder: (context, index) =>
                  WarehouseCard(warehouse: warehouses[index]),
            ),
            const SizedBox(height: AppSpacing.lg),
            if (isMobile)
              const Column(
                children: [
                  _TransferForm(),
                  SizedBox(height: AppSpacing.lg),
                  _WarehouseTable(),
                ],
              )
            else
              const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: _TransferForm()),
                  SizedBox(width: AppSpacing.lg),
                  Expanded(child: _WarehouseTable()),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _TransferForm extends StatelessWidget {
  const _TransferForm();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Transfer Stock',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: AppSpacing.lg),
            const CustomTextField(label: 'Product'),
            const SizedBox(height: AppSpacing.md),
            const CustomTextField(label: 'From Warehouse'),
            const SizedBox(height: AppSpacing.md),
            const CustomTextField(label: 'To Warehouse'),
            const SizedBox(height: AppSpacing.md),
            const CustomTextField(label: 'Quantity'),
            const SizedBox(height: AppSpacing.lg),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {},
                child: const Text('Initiate Transfer'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WarehouseTable extends ConsumerWidget {
  const _WarehouseTable();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final warehouses = ref.watch(warehousesProvider);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: SizedBox(
          height: 320,
          child: DataTable2(
            columns: const [
              DataColumn(label: Text('Warehouse')),
              DataColumn(label: Text('Manager')),
              DataColumn(label: Text('Location')),
              DataColumn(label: Text('Capacity')),
            ],
            rows: [
              for (final warehouse in warehouses)
                DataRow(
                  cells: [
                    DataCell(Text(warehouse.name)),
                    DataCell(Text(warehouse.manager)),
                    DataCell(Text(warehouse.location)),
                    DataCell(
                      Text('${warehouse.usedCapacity}/${warehouse.capacity}'),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
