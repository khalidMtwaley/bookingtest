import 'package:bookingtest/core/enum/cubit_state/cubit_state.dart';
import 'package:bookingtest/features/booking/presentation/cubit/booking_states.dart';
import 'package:bookingtest/features/classes/data/models/classes_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repo/booking_repo.dart';

class BookingCubit extends Cubit<BookingStates> {
  final BookingRepo repo;

  BookingCubit(this.repo) : super(const BookingStates());

  Future<void> book({
    required String userId,
    required int userCredits,
    required ClassModel classModel,
  }) async {
    emit(state.copyWith(state: CubitState.loading));

    final result = await repo.bookClass(
      userId: userId,
      userCredits: userCredits,
      classModel: classModel,
    );

    result.fold(
      (failure) {
        emit(state.copyWith(
          state: CubitState.failure,
          error: failure.errMessage,
        ));
      },
      (msg) {
        emit(state.copyWith(
          state: CubitState.success,
          message: msg,
        ));
      },
    );
  }
}
