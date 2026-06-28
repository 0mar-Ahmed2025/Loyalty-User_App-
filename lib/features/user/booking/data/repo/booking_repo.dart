import 'package:dartz/dartz.dart';
import 'package:user_app/core/network/api_helper.dart';
import 'package:user_app/core/network/api_response.dart';
import 'package:user_app/core/network/end_points.dart';
import 'package:user_app/features/user/booking/data/models/booking_model.dart';

class BookingRepo {
  APIHelper apiHelper = APIHelper();

  Future<Either<String, List<BookingModel>>> getAllBookings() async {
    try {
      var response = await apiHelper.getRequest(
        endPoint: EndPoints.booking,
        isProtected: true,
      );

      if (response.status) {
        var bookingResponse = BookingResponseModel.fromJson(
          response.data as Map<String, dynamic>,
        );
        return right(bookingResponse.data!.bookings ?? []);
      } else {
        return left(response.message);
      }
    } catch (e) {
      return left(ApiResponse.fromError(e).message);
    }
  }

  Future<Either<String, String>> createBooking({
    required String productId,
  }) async {
    try {
      var response = await apiHelper.postRequest(
        endPoint: EndPoints.booking,
        isProtected: true,
        data: {"productId": productId},
      );

      if (response.status) {
        return right(response.message);
      } else {
        return left(response.message);
      }
    } catch (e) {
      return left(ApiResponse.fromError(e).message);
    }
  }

  Future<Either<String, String>> cancelBooking({
    required String bookingId,
  }) async {
    try {
      var response = await apiHelper.patchRequest(
        endPoint: '${EndPoints.booking}/$bookingId/cancel',
        isProtected: true,
      );

      if (response.status) {
        return right(response.message);
      } else {
        return left(response.message);
      }
    } catch (e) {
      return left(ApiResponse.fromError(e).message);
    }
  }
}
