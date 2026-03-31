import 'package:flutter/material.dart';

import '../constants/app_spacing.dart';
import '../models/warehouse_model.dart';

class WarehouseCard extends StatelessWidget {
  const WarehouseCard({
    super.key,
    required this.warehouse,
  });

  final WarehouseModel warehouse;

  @override
  Widget build(BuildContext context) {
    final usage = warehouse.usedCapacity / warehouse.capacity;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(warehouse.name, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: AppSpacing.xs),
            Text(warehouse.location),
            const SizedBox(height: AppSpacing.md),
            LinearProgressIndicator(value: usage),
            const SizedBox(height: AppSpacing.sm),
            Text(
              '${warehouse.usedCapacity.toStringAsFixed(0)} / ${warehouse.capacity.toStringAsFixed(0)} tons',
            ),
            const SizedBox(height: AppSpacing.sm),
            Text('Manager: ${warehouse.manager}'),
          ],
        ),
      ),
    );
  }
}
