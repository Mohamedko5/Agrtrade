class ProductModel {
  const ProductModel({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.quantity,
    required this.grade,
    required this.unit,
    required this.description,
    required this.warehouseId,
    required this.status,
    required this.origin,
  });

  final String id;
  final String name;
  final String category;
  final double price;
  final double quantity;
  final String grade;
  final String unit;
  final String description;
  final String warehouseId;
  final String status;
  final String origin;
}
