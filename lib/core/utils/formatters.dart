import 'package:intl/intl.dart';

class AppFormatters {
  static final currency = NumberFormat.currency(symbol: '\$', decimalDigits: 2);
  static final compactCurrency = NumberFormat.compactCurrency(symbol: '\$');
  static final date = DateFormat('dd MMM yyyy');
  static final time = DateFormat('hh:mm a');
}
