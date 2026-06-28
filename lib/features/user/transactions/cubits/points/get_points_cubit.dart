// ignore_for_file: strict_top_level_inference

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/features/user/transactions/data/repos/points_repo.dart';
import 'get_points_state.dart';

class GetPointsCubit extends Cubit<GetPointsState> {
  GetPointsCubit() : super(GetPointsInitial());

  static GetPointsCubit get(context) => BlocProvider.of(context);

  final PointsRepository repo = PointsRepository();

  Future<void> getPointsTransactions() async {
    emit(GetPointsLoading());

    var result = await repo.getPointsTransactions();

    result.fold(
      (errorMsg) => emit(GetPointsError(errorMsg)),
      (transactions) => emit(GetPointsSuccess(transactions)),
    );
  }
}
