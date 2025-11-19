import 'package:bookingtest/core/cache/hive/hive_methods.dart';
import 'package:bookingtest/features/auth/data/repo/auth_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_states.dart';
import '../../../../../core/enum/cubit_state/cubit_state.dart';

class AuthCubit extends Cubit<AuthStates> {
  final AuthRepo repo;

  AuthCubit(this.repo) : super(const AuthStates());

  Future<void> login(String email, String password) async {
    emit(state.copyWith(loginState: CubitState.loading));

    final result = await repo.login(email: email, password: password);

    result.fold(
      (failure) {
        emit(state.copyWith(
          loginState: CubitState.failure,
          errorMessage: failure.errMessage,
        ));
      },
      (user) {
        HiveMethods.updateUserId(user.id);
        HiveMethods.updateCredits(user.credits);
        emit(state.copyWith(
          loginState: CubitState.success,
          user: user,
        ));
      },
    );
  }
}
