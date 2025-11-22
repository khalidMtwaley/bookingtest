import 'package:bookingtest/core/cache/hive/hive_methods.dart';
import 'package:bookingtest/core/enum/cubit_state/cubit_state.dart';
import 'package:bookingtest/features/business_dasboard/data/repo/dashboard_repo.dart';
import 'package:bookingtest/features/business_dasboard/presentation/cubit/dashboard_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DashboardCubit extends Cubit<DashboardStates> {
  final DashboardRepo repo;

  DashboardCubit(this.repo) : super(const DashboardStates());

  Future<void> loadBookings(String businessId) async {
    emit(state.copyWith(state: CubitState.loading));

    final result = await repo.getBusinessBookings(businessId);

    result.fold(
      (failure) => emit(
        state.copyWith(state: CubitState.failure, error: failure.errMessage),
      ),
      (data) => emit(
        state.copyWith(state: CubitState.success, bookings: data),
      ),
    );
  }

  Future<void> confirmBooking(String bookingId) async {
    await repo.confirmBooking(bookingId);
    loadBookings(HiveMethods.getBusinessId());  
  }

  Future<void> cancelBooking(String bookingId) async {
    await repo.cancelBooking(bookingId);
    loadBookings(HiveMethods.getBusinessId());  
  }
}
