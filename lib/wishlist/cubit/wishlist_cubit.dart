import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/model/wishlist_model.dart';
import '../data/repo/wishlist_repo.dart';
import 'wishlist_state.dart';

class WishlistCubit extends Cubit<WishlistState> {
  final WishlistRepoDb wishlistRepoDb;

  WishlistCubit(this.wishlistRepoDb) : super(WishlistInitial());

  Future<void> getWishlistItems() async {
    try {
      emit(WishlistLoading());

      final items = await wishlistRepoDb.getWishlistItems();

      emit(WishlistSuccess(items));
    } catch (error) {
      emit(WishlistFailure(error.toString()));
    }
  }

  Future<void> addToWishlist(WishlistModel item) async {
    try {
      await wishlistRepoDb.addToWishlist(item);
      await getWishlistItems();
    } catch (error) {
      emit(WishlistFailure(error.toString()));
    }
  }

  Future<void> removeFromWishlist(int productId) async {
    try {
      await wishlistRepoDb.removeFromWishlist(productId);
      await getWishlistItems();
    } catch (error) {
      emit(WishlistFailure(error.toString()));
    }
  }
}
