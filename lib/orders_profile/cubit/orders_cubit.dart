import 'package:flutter_bloc/flutter_bloc.dart';
import 'orders_state.dart';
import '../data/repo/orders_repo_firestore.dart';
import '../../cart/data/repo/cart_repo_db.dart';

class OrdersCubit extends Cubit<OrdersState> {
  final OrdersRepoFirestore ordersRepo;
  final CartRepoDb cartRepo;

  OrdersCubit({required this.ordersRepo, required this.cartRepo})
    : super(OrdersInitial());

  Future<void> fetchUserOrders() async {
    emit(OrdersLoading());
    try {
      final orders = await ordersRepo.getMyOrders();
      emit(OrdersSuccess(orders));
    } catch (e) {
      emit(OrdersFailure(e.toString()));
    }
  }

  Future<void> placeOrder({required double totalPrice}) async {
    emit(CheckoutLoading());
    try {
      final cartItems = await cartRepo.getCartItems();

      if (cartItems.isEmpty) {
        emit(CheckoutFailure('is Empt'));
        return;
      }

      await ordersRepo.createOrder(items: cartItems, total: totalPrice);

      await cartRepo.clearCart();

      emit(CheckoutSuccess());
    } catch (e) {
      emit(CheckoutFailure(e.toString()));
    }
  }
}
