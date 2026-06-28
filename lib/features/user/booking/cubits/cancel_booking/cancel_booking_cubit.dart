// ignore_for_file: strict_top_level_inference

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/features/user/booking/cubits/cancel_booking/cancel_booking_state.dart';
import 'package:user_app/features/user/booking/data/repo/booking_repo.dart';

class CancelBookingCubit extends Cubit<CancelBookingState> {
  CancelBookingCubit() : super(CancelBookingInitial());

  static CancelBookingCubit get(context) => BlocProvider.of(context);

  final BookingRepo repo = BookingRepo();

  Future<void> cancelBooking({required String bookingId}) async {
    emit(CancelBookingLoading());

    var result = await repo.cancelBooking(bookingId: bookingId);

    result.fold(
      (errorMsg) => emit(CancelBookingError(errorMsg)),
      (successMsg) => emit(CancelBookingSuccess(successMsg)),
    );
  }
}
