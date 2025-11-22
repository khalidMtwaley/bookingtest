import 'package:bookingtest/features/booking/data/models/booking_model.dart';
import 'package:equatable/equatable.dart';
import 'package:bookingtest/core/enum/cubit_state/cubit_state.dart';

class DashboardStates extends Equatable {
  final CubitState state;
  final List<BookingModel> bookings;
  final String? error;

  const DashboardStates({
    this.state = CubitState.initial,
    this.bookings = const [],
    this.error,
  });

  DashboardStates copyWith({
    CubitState? state,
    List<BookingModel>? bookings,
    String? error,
  }) {
    return DashboardStates(
      state: state ?? this.state,
      bookings: bookings ?? this.bookings,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [state, bookings, error];
}
