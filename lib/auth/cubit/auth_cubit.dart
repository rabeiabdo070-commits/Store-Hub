import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/repo/auth_repo.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepo authRepo;

  AuthCubit(this.authRepo) : super(AuthInitial());

  Future<void> register({
    required String email,
    required String password,
  }) async {
    try {
      emit(AuthLoading());

      await authRepo.register(email: email, password: password);

      emit(AuthSuccess());
    } catch (error) {
      emit(AuthFailure(error.toString()));
    }
  }

  Future<void> login({required String email, required String password}) async {
    try {
      emit(AuthLoading());

      await authRepo.login(email: email, password: password);

      emit(AuthSuccess());
    } catch (error) {
      emit(AuthFailure(error.toString()));
    }
  }

  Future<void> logout() async {
    try {
      await authRepo.logout();
      emit(AuthInitial());
    } catch (error) {
      emit(AuthFailure(error.toString()));
    }
  }
}
