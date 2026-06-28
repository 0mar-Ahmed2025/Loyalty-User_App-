abstract class CreateBookingState {}

class CreateBookingInitial extends CreateBookingState {}

class CreateBookingLoading extends CreateBookingState {}

class CreateBookingSuccess extends CreateBookingState {
  final String message;
  CreateBookingSuccess(this.message);
}

class CreateBookingError extends CreateBookingState {
  final String error;
  CreateBookingError(this.error);
}