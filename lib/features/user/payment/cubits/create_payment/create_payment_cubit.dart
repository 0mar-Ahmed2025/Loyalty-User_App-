// ignore_for_file: strict_top_level_inference

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/features/user/payment/data/repos/payment_repo.dart';
import 'create_payment_state.dart';

class CreatePaymentCubit extends Cubit<CreatePaymentState> {
  CreatePaymentCubit() : super(CreatePaymentInitial());

  static CreatePaymentCubit get(context) => BlocProvider.of(context);

  final PaymentRepository repo = PaymentRepository();

  Future<void> createPayment({required String bookingId}) async {
    emit(CreatePaymentLoading());

    var result = await repo.createPayment(bookingId: bookingId);

    result.fold(
      (errorMsg) => emit(CreatePaymentError(errorMsg)),
      (successMsg) => emit(CreatePaymentSuccess(successMsg)),
    );
  }
}
