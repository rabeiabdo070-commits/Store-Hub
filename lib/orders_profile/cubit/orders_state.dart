import '../data/model/order_model.dart';

abstract class OrdersState {}

class OrdersInitial extends OrdersState {}

class OrdersLoading extends OrdersState {}

class OrdersSuccess extends OrdersState {
  final List<OrderModel> orders;
  OrdersSuccess(this.orders);
}

class OrdersFailure extends OrdersState {
  final String errorMessage;
  OrdersFailure(this.errorMessage);
}

class CheckoutLoading extends OrdersState {}

class CheckoutSuccess extends OrdersState {}

class CheckoutFailure extends OrdersState {
  final String errorMessage;
  CheckoutFailure(this.errorMessage);
}
