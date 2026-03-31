class InventoryRecordModel {
  const InventoryRecordModel({
    required this.id,
    required this.productId,
    required this.productName,
    required this.warehouseName,
    required this.type,
    required this.quantity,
    required this.date,
    required this.reference,
  });

  final String id;
  final String productId;
  final String productName;
  final String warehouseName;
  final String type;
  final double quantity;
  final DateTime date;
  final String reference;
}
