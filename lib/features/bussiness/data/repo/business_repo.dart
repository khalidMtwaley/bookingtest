import 'package:bookingtest/core/error/failures.dart';
import 'package:bookingtest/features/bussiness/data/models/bussiness_model.dart';
import 'package:dartz/dartz.dart';

abstract class BusinessRepo {
  Future<Either<Failure, List<BusinessModel>>> getBusinesses();
}
