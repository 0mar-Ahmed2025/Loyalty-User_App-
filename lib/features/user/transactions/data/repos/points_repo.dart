import 'package:dartz/dartz.dart';
import 'package:user_app/core/network/api_helper.dart';
import 'package:user_app/core/network/api_response.dart';
import 'package:user_app/core/network/end_points.dart';
import 'package:user_app/features/user/transactions/data/models/points_response_model.dart';

class PointsRepository {
  APIHelper apiHelper = APIHelper();

  Future<Either<String, List<PointHistoryModel>>>
  getPointsTransactions() async {
    try {
      var response = await apiHelper.getRequest(
        endPoint: EndPoints.userPoints,
        isProtected: true,
        sendRefreshToken: false,
      );

      if (response.status) {
        var pointsResponse = PointsResponseModel.fromJson(
          response.data as Map<String, dynamic>,
        );
        return right(pointsResponse.data!.points ?? []);
      } else {
        return left(response.message);
      }
    } catch (e) {
      return left(ApiResponse.fromError(e).message);
    }
  }
}
