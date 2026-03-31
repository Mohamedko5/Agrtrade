class CustomerModel {
  const CustomerModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.location,
    required this.segment,
    required this.totalOrders,
  });

  final String id;
  final String name;
  final String email;
  final String phone;
  final String location;
  final String segment;
  final int totalOrders;
}
