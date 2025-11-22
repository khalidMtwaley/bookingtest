import 'package:bookingtest/core/error/failures.dart';
import 'package:bookingtest/core/network/api_consumer.dart';
import 'package:bookingtest/core/network/end_points.dart';
import 'package:bookingtest/features/booking/data/models/booking_model.dart';
import 'package:bookingtest/features/business_dasboard/data/repo/dashboard_repo.dart';
import 'package:dartz/dartz.dart';

class DashboardRepoImpl implements DashboardRepo {
  final ApiConsumer api;
  DashboardRepoImpl(this.api);

  @override
  Future<Either<Failure, List<BookingModel>>> getBusinessBookings(
      String businessId) async {
    try {
      final classesResp = await api.get(
        '${EndPoints.baseUrlClasses}${EndPoints.classes}',
        queryParameters: {'businessId': businessId},
      );

      final classIds =
          (classesResp as List).map((e) => e['id'].toString()).toList();

      final bookings = <BookingModel>[];

      for (var id in classIds) {
        final resp = await api.get(
          '${EndPoints.baseUrlClasses}${EndPoints.bookings}',
          queryParameters: {'classId': id},
        );

        bookings.addAll(
          (resp as List).map((e) => BookingModel.fromJson(e)).toList(),
        );
      }

      return Right(bookings);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> confirmBooking(String bookingId) async {
    try {
      await api.put(
        '${EndPoints.baseUrlClasses}${EndPoints.bookings}/$bookingId',
        body: {"status": "confirmed"},
      );
      return Right("Confirmed");
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> cancelBooking(String bookingId) async {
    try {
      await api.put(
        '${EndPoints.baseUrlClasses}${EndPoints.bookings}/$bookingId',
        body: {"status": "cancelled"},
      );
      return Right("Cancelled");
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
