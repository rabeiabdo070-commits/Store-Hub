import '../data/model/wishlist_model.dart';

abstract class WishlistState {}

class WishlistInitial extends WishlistState {}

class WishlistLoading extends WishlistState {}

class WishlistSuccess extends WishlistState {
  final List<WishlistModel> items;

  WishlistSuccess(this.items);
}

class WishlistFailure extends WishlistState {
  final String errorMessage;

  WishlistFailure(this.errorMessage);
}
