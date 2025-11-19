import 'package:bookingtest/core/enum/cubit_state/cubit_state.dart';
import 'package:bookingtest/features/bussiness/data/repo/business_repo.dart';
import 'package:bookingtest/features/bussiness/presentation/cubit/business_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BusinessCubit extends Cubit<BusinessStates> {
  final BusinessRepo repo;

  BusinessCubit(this.repo) : super(const BusinessStates());

  Future<void> loadBusinesses() async {
    emit(state.copyWith(state: CubitState.loading));

    final result = await repo.getBusinesses();

    result.fold(
      (failure) {
        emit(state.copyWith(
          state: CubitState.failure,
          error: failure.errMessage,
        ));
      },
      (list) {
        emit(state.copyWith(
          state: CubitState.success,
          businesses: list,
        ));
      },
    );
  }
}
