import 'package:user_app/features/user/booking/data/models/booking_model.dart';

abstract class GetBookingsState {}

class GetBookingsInitial extends GetBookingsState {}

class GetBookingsLoading extends GetBookingsState {}

class GetBookingsSuccess extends GetBookingsState {
  final List<BookingModel> bookings;
  GetBookingsSuccess(this.bookings);
}

class GetBookingsError extends GetBookingsState {
  final String error;
  GetBookingsError(this.error);
}
