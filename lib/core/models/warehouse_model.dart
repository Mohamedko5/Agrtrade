class WarehouseModel {
  const WarehouseModel({
    required this.id,
    required this.name,
    required this.location,
    required this.capacity,
    required this.usedCapacity,
    required this.manager,
    required this.temperature,
  });

  final String id;
  final String name;
  final String location;
  final double capacity;
  final double usedCapacity;
  final String manager;
  final String temperature;
}
