class InvoiceModel {
  const InvoiceModel({
    required this.id,
    required this.customerName,
    required this.issueDate,
    required this.status,
    required this.subtotal,
    required this.taxRate,
    required this.total,
    required this.items,
  });

  final String id;
  final String customerName;
  final DateTime issueDate;
  final String status;
  final double subtotal;
  final double taxRate;
  final double total;
  final List<String> items;
}
