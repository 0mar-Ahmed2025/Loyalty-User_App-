// ignore_for_file: strict_top_level_inference

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/features/user/booking/data/models/booking_model.dart';
import 'package:user_app/features/user/booking/data/repo/booking_repo.dart';
import 'get_bookings_state.dart';

class GetBookingsCubit extends Cubit<GetBookingsState> {
  GetBookingsCubit() : super(GetBookingsInitial());

  static GetBookingsCubit get(context) => BlocProvider.of(context);

  final BookingRepo repo = BookingRepo();
  List<BookingModel> bookings = [];

  Future<void> getAllBookings() async {
    emit(GetBookingsLoading());

    var result = await repo.getAllBookings();

    result.fold((errorMsg) => emit(GetBookingsError(errorMsg)), (bookingsList) {
      bookings = bookingsList;
      emit(GetBookingsSuccess(bookingsList));
    });
  }
}
