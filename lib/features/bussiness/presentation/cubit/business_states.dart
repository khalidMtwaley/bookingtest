import 'package:bookingtest/core/enum/cubit_state/cubit_state.dart';
import 'package:bookingtest/features/bussiness/data/models/bussiness_model.dart';
import 'package:equatable/equatable.dart';

class BusinessStates extends Equatable {
  final CubitState state;
  final List<BusinessModel> businesses;
  final String? error;

  const BusinessStates({
    this.state = CubitState.initial,
    this.businesses = const [],
    this.error,
  });

  BusinessStates copyWith({
    CubitState? state,
    List<BusinessModel>? businesses,
    String? error,
  }) {
    return BusinessStates(
      state: state ?? this.state,
      businesses: businesses ?? this.businesses,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [state, businesses, error];
}
