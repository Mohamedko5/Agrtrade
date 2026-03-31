class DashboardSummaryModel {
  const DashboardSummaryModel({
    required this.totalProducts,
    required this.totalWarehouses,
    required this.totalStock,
    required this.dailySales,
    required this.dailyExpenses,
    required this.profit,
  });

  final int totalProducts;
  final int totalWarehouses;
  final double totalStock;
  final double dailySales;
  final double dailyExpenses;
  final double profit;
}
