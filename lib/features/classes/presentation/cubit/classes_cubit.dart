import 'package:bookingtest/core/enum/cubit_state/cubit_state.dart';
import 'package:bookingtest/features/classes/data/repo/classes_repo.dart';
import 'package:bookingtest/features/classes/presentation/cubit/classes_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ClassesCubit extends Cubit<ClassesStates> {
  final ClassesRepo repo;

  ClassesCubit(this.repo) : super(const ClassesStates());

  Future<void> loadClasses(String businessId) async {
    emit(state.copyWith(state: CubitState.loading));

    final result = await repo.getClasses(businessId);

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
          classes: list,
        ));
      },
    );
  }
}
