import 'package:bookingtest/core/error/failures.dart';
import 'package:bookingtest/features/classes/data/models/classes_model.dart';
import 'package:dartz/dartz.dart';


abstract class BookingRepo {
  Future<Either<Failure, String>> bookClass({
    required String userId,
    required int userCredits,
    required ClassModel classModel,
  });
}
