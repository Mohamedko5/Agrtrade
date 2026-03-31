class OrderModel {
  const OrderModel({
    required this.id,
    required this.customerName,
    required this.productNames,
    required this.total,
    required this.status,
    required this.date,
    required this.trackingSteps,
  });

  final String id;
  final String customerName;
  final List<String> productNames;
  final double total;
  final String status;
  final DateTime date;
  final List<String> trackingSteps;
}
