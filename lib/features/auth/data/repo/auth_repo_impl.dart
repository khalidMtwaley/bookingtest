import 'package:bookingtest/core/error/failures.dart';
import 'package:bookingtest/core/network/api_consumer.dart';
import 'package:bookingtest/core/network/end_points.dart';
import 'package:bookingtest/features/auth/data/models/user_model.dart';
import 'package:bookingtest/features/auth/data/repo/auth_repo.dart';
import 'package:dartz/dartz.dart';

class AuthRepoImpl implements AuthRepo {
  final ApiConsumer api;

  AuthRepoImpl(this.api);

  @override
  Future<Either<Failure, UserModel>> login({
    required String email,
    required String password,
  }) async {
    try {
      final resp = await api.get(
        EndPoints.baseUrlUsers + EndPoints.users,
        queryParameters: {'email': email},
      );

      if (resp is List && resp.isNotEmpty) {
        final user = UserModel.fromJson(resp[0]);
// ! i couldnt create a login api on mockApi site (post request)
//! so i used get request to get user by email and check password here
        if (user.password == password) {
          return Right(user);
        } else {
          return Left(ServerFailure("Wrong password"));
        }
      } else {
        return Left(ServerFailure("Email not found"));
      }
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
