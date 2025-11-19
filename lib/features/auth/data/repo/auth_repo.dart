import 'package:bookingtest/core/error/failures.dart';
import 'package:bookingtest/features/auth/data/models/user_model.dart';
import 'package:dartz/dartz.dart';


abstract class AuthRepo {
  Future<Either<Failure, UserModel>> login({
    required String email,
    required String password,
  });
}
