import 'package:bookingtest/core/enum/cubit_state/cubit_state.dart';
import 'package:bookingtest/features/classes/data/models/classes_model.dart';
import 'package:equatable/equatable.dart';

class ClassesStates extends Equatable {
  final CubitState state;
  final List<ClassModel> classes;
  final String? error;

  const ClassesStates({
    this.state = CubitState.initial,
    this.classes = const [],
    this.error,
  });

  ClassesStates copyWith({
    CubitState? state,
    List<ClassModel>? classes,
    String? error,
  }) {
    return ClassesStates(
      state: state ?? this.state,
      classes: classes ?? this.classes,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [state, classes, error];
}
