import 'package:bookingtest/core/error/failures.dart';
import 'package:bookingtest/features/classes/data/models/classes_model.dart';
import 'package:dartz/dartz.dart';

abstract class ClassesRepo {
  Future<Either<Failure, List<ClassModel>>> getClasses(String businessId);
}
