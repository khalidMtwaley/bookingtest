import 'package:bookingtest/core/error/failures.dart';
import 'package:bookingtest/core/network/api_consumer.dart';
import 'package:bookingtest/core/network/end_points.dart';
import 'package:bookingtest/features/classes/data/models/classes_model.dart';
import 'package:bookingtest/features/classes/data/repo/classes_repo.dart';
import 'package:dartz/dartz.dart';

class ClassesRepoImpl implements ClassesRepo {
  final ApiConsumer api;

  ClassesRepoImpl(this.api);

  @override
  Future<Either<Failure, List<ClassModel>>> getClasses(
      String businessId) async {
    try {
      final resp = await api.get(
        '${EndPoints.baseUrlClasses}${EndPoints.classes}',
        queryParameters: {'businessId': businessId},
      );

      final list = (resp as List)
          .map((e) => ClassModel.fromJson(e))
          .toList();

      return Right(list);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
