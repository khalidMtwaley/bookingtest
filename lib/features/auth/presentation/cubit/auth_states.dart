import 'package:bookingtest/core/enum/cubit_state/cubit_state.dart';
import 'package:bookingtest/features/auth/data/models/user_model.dart';
import 'package:equatable/equatable.dart';

class AuthStates extends Equatable {
  final CubitState loginState;
  final String? errorMessage;
  final UserModel? user;

  const AuthStates({
    this.loginState = CubitState.initial,
    this.errorMessage,
    this.user,
  });

  AuthStates copyWith({
    CubitState? loginState,
    String? errorMessage,
    UserModel? user,
  }) {
    return AuthStates(
      loginState: loginState ?? this.loginState,
      errorMessage: errorMessage ?? this.errorMessage,
      user: user ?? this.user,
    );
  }

  @override
  List<Object?> get props => [loginState, errorMessage, user];
}
