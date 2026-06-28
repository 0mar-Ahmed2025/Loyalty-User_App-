import 'package:dartz/dartz.dart';
import 'package:user_app/core/network/api_helper.dart';
import 'package:user_app/core/network/api_response.dart';
import 'package:user_app/core/network/end_points.dart';

class PaymentRepository {
  final APIHelper apiHelper = APIHelper();

  // Future<Either<String, List<PaymentModel>>> getPayments() async {
  //   try {
  //     var response = await apiHelper.getRequest(
  //       endPoint: EndPoints.payments,
  //       isProtected: true,
  //     );

  //     if (response.status) {
  //       var paymentResponse = PaymentResponseModel.fromJson(
  //         response.data as Map<String, dynamic>,
  //       );
  //       return right(paymentResponse.data?.payments ?? []);
  //     } else {
  //       return left(response.message);
  //     }
  //   } catch (e) {
  //     return left(ApiResponse.fromError(e).message);
  //   }
  // }

  Future<Either<String, String>> createPayment({
    required String bookingId,
  }) async {
    try {
      var response = await apiHelper.postRequest(
        endPoint: "${EndPoints.createPayment}/$bookingId",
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
