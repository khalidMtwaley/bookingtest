import 'package:bookingtest/core/enum/cubit_state/cubit_state.dart';
import 'package:equatable/equatable.dart';

class BookingStates extends Equatable {
  final CubitState state;
  final String? message;
  final String? error;

  const BookingStates({
    this.state = CubitState.initial,
    this.message,
    this.error,
  });

  BookingStates copyWith({
    CubitState? state,
    String? message,
    String? error,
  }) {
    return BookingStates(
      state: state ?? this.state,
      message: message ?? this.message,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [state, message, error];
}
