import 'package:flutter/material.dart';

import '../constants/app_spacing.dart';
import '../models/product_model.dart';
import '../utils/formatters.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
    this.onTap,
    this.footer,
  });

  final ProductModel product;
  final VoidCallback? onTap;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 110,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                ),
                alignment: Alignment.center,
                child: Icon(
                  Icons.agriculture_rounded,
                  size: 44,
                  color: theme.colorScheme.onPrimaryContainer,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(product.category, style: theme.textTheme.labelMedium),
              const SizedBox(height: AppSpacing.xs),
              Text(product.name, style: theme.textTheme.titleMedium),
              const SizedBox(height: AppSpacing.xs),
              Text(
                '${AppFormatters.currency.format(product.price)} / ${product.unit}',
                style: theme.textTheme.bodyLarge,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                '${product.quantity.toStringAsFixed(0)} ${product.unit} available',
                style: theme.textTheme.bodyMedium,
              ),
              const Spacer(),
              footer ??
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Chip(label: Text(product.status)),
                  ),
            ],
          ),
        ),
      ),
    );
  }
}
