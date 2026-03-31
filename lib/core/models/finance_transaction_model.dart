class FinanceTransactionModel {
  const FinanceTransactionModel({
    required this.id,
    required this.title,
    required this.category,
    required this.type,
    required this.amount,
    required this.date,
    required this.method,
    required this.reference,
  });

  final String id;
  final String title;
  final String category;
  final String type;
  final double amount;
  final DateTime date;
  final String method;
  final String reference;
}
