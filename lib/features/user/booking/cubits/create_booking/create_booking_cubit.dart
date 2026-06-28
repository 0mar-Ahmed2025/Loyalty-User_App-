// ignore_for_file: strict_top_level_inference

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/features/user/booking/data/repo/booking_repo.dart';
import 'create_booking_state.dart';

class CreateBookingCubit extends Cubit<CreateBookingState> {
  CreateBookingCubit() : super(CreateBookingInitial());

  static CreateBookingCubit get(context) => BlocProvider.of(context);

  final BookingRepo repo = BookingRepo();

  Future<void> createBooking({required String productId}) async {
    emit(CreateBookingLoading());

    var result = await repo.createBooking(productId: productId);

    result.fold(
      (errorMsg) => emit(CreateBookingError(errorMsg)),
      (successMsg) => emit(CreateBookingSuccess(successMsg)),
    );
  }
}
