abstract class CreatePaymentState {}

class CreatePaymentInitial extends CreatePaymentState {}

class CreatePaymentLoading extends CreatePaymentState {}

class CreatePaymentSuccess extends CreatePaymentState {
  final String message;
  CreatePaymentSuccess(this.message);
}

class CreatePaymentError extends CreatePaymentState {
  final String error;
  CreatePaymentError(this.error);
}
