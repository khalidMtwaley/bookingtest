import 'package:bookingtest/core/error/failures.dart';
import 'package:bookingtest/core/network/api_consumer.dart';
import 'package:bookingtest/core/network/end_points.dart';
import 'package:bookingtest/features/bussiness/data/models/bussiness_model.dart';
import 'package:bookingtest/features/bussiness/data/repo/business_repo.dart';
import 'package:dartz/dartz.dart';

class BusinessRepoImpl implements BusinessRepo {
  final ApiConsumer api;

  BusinessRepoImpl(this.api);

  @override
  Future<Either<Failure, List<BusinessModel>>> getBusinesses() async {
    try {
      final resp = await api.get(
        '${EndPoints.baseUrlUsers}${EndPoints.businesses}',
      );

      final list = (resp as List)
          .map((e) => BusinessModel.fromJson(e))
          .toList();

      return Right(list);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
