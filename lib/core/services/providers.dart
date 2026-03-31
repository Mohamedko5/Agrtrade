import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/models.dart';
import 'mock_data_service.dart';

final mockDataServiceProvider = Provider<MockDataService>(
  (ref) => const MockDataService(),
);

final authControllerProvider = ChangeNotifierProvider<AuthController>(
  (ref) => AuthController(ref),
);

final themeModeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.light);

final productsProvider = Provider<List<ProductModel>>(
  (ref) => ref.watch(mockDataServiceProvider).products,
);
final warehousesProvider = Provider<List<WarehouseModel>>(
  (ref) => ref.watch(mockDataServiceProvider).warehouses,
);
final inventoryProvider = Provider<List<InventoryRecordModel>>(
  (ref) => ref.watch(mockDataServiceProvider).inventoryRecords,
);
final financeProvider = Provider<List<FinanceTransactionModel>>(
  (ref) => ref.watch(mockDataServiceProvider).financeTransactions,
);
final invoicesProvider = Provider<List<InvoiceModel>>(
  (ref) => ref.watch(mockDataServiceProvider).invoices,
);
final ordersProvider = Provider<List<OrderModel>>(
  (ref) => ref.watch(mockDataServiceProvider).orders,
);
final customersProvider = Provider<List<CustomerModel>>(
  (ref) => ref.watch(mockDataServiceProvider).customers,
);
final predictionsProvider = Provider<List<PricePredictionModel>>(
  (ref) => ref.watch(mockDataServiceProvider).predictions,
);
final dashboardSummaryProvider = Provider<DashboardSummaryModel>(
  (ref) => ref.watch(mockDataServiceProvider).dashboardSummary,
);

final cartProvider = StateNotifierProvider<CartController, List<CartLine>>(
  (ref) => CartController(),
);

class AuthController extends ChangeNotifier {
  AuthController(this.ref);

  final Ref ref;
  UserModel? currentUser;

  void loginAsRole(UserRole role) {
    final users = ref.read(mockDataServiceProvider).users;
    currentUser = users.firstWhere((user) => user.role == role);
    notifyListeners();
  }

  void logout() {
    currentUser = null;
    notifyListeners();
  }
}

class CartLine {
  const CartLine({
    required this.product,
    required this.quantity,
  });

  final ProductModel product;
  final int quantity;

  double get total => product.price * quantity;

  CartLine copyWith({
    ProductModel? product,
    int? quantity,
  }) {
    return CartLine(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
    );
  }
}

class CartController extends StateNotifier<List<CartLine>> {
  CartController() : super(const []);

  void addProduct(ProductModel product) {
    final index = state.indexWhere((line) => line.product.id == product.id);
    if (index == -1) {
      state = [...state, CartLine(product: product, quantity: 1)];
      return;
    }

    final updated = [...state];
    updated[index] = updated[index].copyWith(
      quantity: updated[index].quantity + 1,
    );
    state = updated;
  }

  void updateQuantity(String productId, int quantity) {
    if (quantity <= 0) {
      removeProduct(productId);
      return;
    }

    state = [
      for (final line in state)
        if (line.product.id == productId)
          line.copyWith(quantity: quantity)
        else
          line,
    ];
  }

  void removeProduct(String productId) {
    state = state.where((line) => line.product.id != productId).toList();
  }

  void clear() => state = const [];
}
