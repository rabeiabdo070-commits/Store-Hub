import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/model/cart_model.dart';
import '../data/repo/cart_repo_db.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  final CartRepoDb cartRepoDb;

  CartCubit(this.cartRepoDb) : super(CartInitial());

  Future<void> getCartItems() async {
    try {
      emit(CartLoading());

      final items = await cartRepoDb.getCartItems();

      emit(CartSuccess(items));
    } catch (error) {
      emit(CartFailure(error.toString()));
    }
  }

  Future<void> addToCart(CartModel item) async {
    try {
      await cartRepoDb.addToCart(item);
      await getCartItems();
    } catch (error) {
      emit(CartFailure(error.toString()));
    }
  }

  Future<void> increaseQuantity(CartModel item) async {
    try {
      await cartRepoDb.updateQuantity(
        productId: item.productId,
        quantity: item.quantity + 1,
      );

      await getCartItems();
    } catch (error) {
      emit(CartFailure(error.toString()));
    }
  }

  Future<void> decreaseQuantity(CartModel item) async {
    try {
      await cartRepoDb.updateQuantity(
        productId: item.productId,
        quantity: item.quantity - 1,
      );

      await getCartItems();
    } catch (error) {
      emit(CartFailure(error.toString()));
    }
  }

  Future<void> deleteItem(int productId) async {
    try {
      await cartRepoDb.deleteItem(productId);
      await getCartItems();
    } catch (error) {
      emit(CartFailure(error.toString()));
    }
  }

  Future<void> clearCart() async {
    try {
      await cartRepoDb.clearCart();
      await getCartItems();
    } catch (error) {
      emit(CartFailure(error.toString()));
    }
  }
}
