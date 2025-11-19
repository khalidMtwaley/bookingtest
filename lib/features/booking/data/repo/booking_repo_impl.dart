import 'package:bookingtest/core/error/failures.dart';
import 'package:bookingtest/core/network/api_consumer.dart';
import 'package:bookingtest/core/network/end_points.dart';
import 'package:bookingtest/features/booking/data/repo/booking_repo.dart';
import 'package:bookingtest/features/classes/data/models/classes_model.dart';
import 'package:dartz/dartz.dart';


class BookingRepoImpl implements BookingRepo {
  final ApiConsumer api;

  BookingRepoImpl(this.api);

  @override
  Future<Either<Failure, String>> bookClass({
    required String userId,
    required int userCredits,
    required ClassModel classModel,
  }) async {
    try {
      if (userCredits < classModel.price) {
        return Left(ServerFailure("Not enough credits"));
      }

      if (classModel.capacity <= 0) {
        return Left(ServerFailure("No available spots in this class"));
      }

      await api.post(
        '${EndPoints.baseUrlClasses}${EndPoints.bookings}',
        body: {
          "userId": userId,
          "classId": classModel.id,
          "status": "confirmed",
          "createdAt": DateTime.now().toIso8601String(),
        },
      );

      final newCredits = userCredits - classModel.price.toInt();

      await api.put(
        '${EndPoints.baseUrlUsers}${EndPoints.users}/$userId',
        body: {
          "credits": newCredits,
        },
      );

      final newCapacity = classModel.capacity - 1;

      await api.put(
        '${EndPoints.baseUrlClasses}${EndPoints.classes}/${classModel.id}',
        body: {
          "capacity": newCapacity,
        },
      );

      return const Right("Booking successful");
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
