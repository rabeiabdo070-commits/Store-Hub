import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/repo/products_repo.dart';
import 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  final ProductsRepo productsRepo;

  ProductsCubit(this.productsRepo) : super(ProductsInitial());
  Future<void> getproducts() async {
    emit(ProductsLoading());
    try {
      final products = await productsRepo.getProducts();
      emit(ProductsSuccess(products));
    } catch (e) {
      emit(ProductsFailure(e.toString()));
    }
  }
}
