import 'package:flutter/material.dart';

import '../../app/theme/app_colors.dart';

class OrderStatusChip extends StatelessWidget {
  const OrderStatusChip({
    super.key,
    required this.status,
  });

  final String status;

  @override
  Widget build(BuildContext context) {
    late final Color color;
    switch (status) {
      case 'Delivered':
      case 'Paid':
        color = AppColors.success;
      case 'Pending':
      case 'Unpaid':
        color = AppColors.warning;
      case 'Cancelled':
        color = AppColors.danger;
      default:
        color = AppColors.info;
    }

    return Chip(
      label: Text(status),
      side: BorderSide(color: color.withValues(alpha: 0.2)),
      backgroundColor: color.withValues(alpha: 0.12),
      labelStyle: TextStyle(color: color, fontWeight: FontWeight.w600),
    );
  }
}
