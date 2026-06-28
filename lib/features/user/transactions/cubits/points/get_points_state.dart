import 'package:user_app/features/user/transactions/data/models/points_response_model.dart';

abstract class GetPointsState {}

class GetPointsInitial extends GetPointsState {}

class GetPointsLoading extends GetPointsState {}

class GetPointsSuccess extends GetPointsState {
  final List<PointHistoryModel> transactions;
  GetPointsSuccess(this.transactions);
}

class GetPointsError extends GetPointsState {
  final String error;
  GetPointsError(this.error);
}
