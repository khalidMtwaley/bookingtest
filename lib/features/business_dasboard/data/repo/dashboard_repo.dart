import 'package:bookingtest/core/error/failures.dart';
import 'package:bookingtest/features/booking/data/models/booking_model.dart';
import 'package:dartz/dartz.dart';

abstract class DashboardRepo {
  Future<Either<Failure, List<BookingModel>>> getBusinessBookings(String businessId);
  Future<Either<Failure, String>> confirmBooking(String bookingId);
  Future<Either<Failure, String>> cancelBooking(String bookingId);
}
