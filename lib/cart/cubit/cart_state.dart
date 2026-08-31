import '../data/model/cart_model.dart';

abstract class CartState {}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartSuccess extends CartState {
  final List<CartModel> items;

  CartSuccess(this.items);
}

class CartFailure extends CartState {
  final String errorMessage;

  CartFailure(this.errorMessage);
}
